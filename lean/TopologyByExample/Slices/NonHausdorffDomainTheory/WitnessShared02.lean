/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Axioms.TowerNumber
public import TopologyByExample.Operators.ClosedExtension
public import TopologyByExample.Operators.CofinitePoint
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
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
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.RightOrderTopologies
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
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.OpenProblems.Solutions.TbeOp5131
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic98 _ _ _ fact0 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact3 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact4 : Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact3 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact5 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact6 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic16 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact7 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact8 : BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic7 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact9 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact10 : T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact9 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact11 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact13 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact14 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact15 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic12 _ _ fact14 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact16 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic34 _ _ fact15 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic99 _ _ _ _ _ _ fact4 fact10 fact8 fact12 fact16 (fun _ _ _ _ _ ↦ «conditional_rule.countable-t1-baire-coherent-compact-open-basis-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact18 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact19 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact20 : CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact19 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic10 _ _ fact11 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact21 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact22 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact25 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : T0Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact25 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact27 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact28 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic33 _ _ fact27 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact29 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic3 _ _ _ fact26 fact28 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact30 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic34 _ _ fact14 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact31 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic36 _ _ fact21 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact32 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic12 _ _ fact17 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact33 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic100 _ _ _ _ fact4 fact23 fact5 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact34 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact35 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic12 _ _ fact16 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact36 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic34 _ _ fact13 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact37 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic15 _ _ _ fact26 fact35 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact38 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact39 : T1Space (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact38 («conditional_rule.countable-power-t1» (X := (CofiniteTopology ℕ)))
theorem fact40 : T1Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact39 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact41 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h76 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h76
  (by
    let X := ℕ
    let h_infinite := h76
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact42 : ¬(T2Space (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact41 («conditional_rule.countable-power-t2» (X := (CofiniteTopology ℕ)))
theorem fact43 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic34 _ _ fact42 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact44 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact45 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact46 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic3 _ _ _ fact40 fact45 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact47 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact48 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact49 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact50 : ¬(TopologyByExample.SoberSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact49 («conditional_rule.countable-power-sober» (X := (CofiniteTopology ℕ)))
theorem fact51 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic33 _ _ fact50 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact52 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic6 _ _ _ fact47 fact51 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact53 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact52 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact54 : BaireSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic7 _ («conditional_rule.alexandroff-duplicate-baire» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact55 : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
theorem fact56 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic33 _ _ fact55 («conditional_rule.alexandroff-duplicate-coherent» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact57 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact58 : CompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact57 («conditional_rule.countable-power-compact» (X := (CofiniteTopology ℕ)))
theorem fact59 : CompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact58 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact60 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact61 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact62 : PrespectralSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic111 _ _ _ fact61 fact57 («conditional_rule.countable-power-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact63 : PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact62 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact64 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic10 _ _ fact61 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact65 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact66 : TopologyByExample.CoreCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic111 _ _ _ fact65 fact57 («conditional_rule.countable-power-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact67 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact66 («conditional_rule.alexandroff-duplicate-core-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact68 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h122 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h122
  (by
    let X := ℕ
    let h_infinite := h122
    exact (inferInstance))
theorem fact69 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact70 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact69 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact71 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact68 fact70 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact72 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → CofiniteTopology ℕ)) :=
  propLogic112 _ _ _ fact71 («conditional_rule.countable-power-not-cds-of-not-td» (X := (CofiniteTopology ℕ)))
theorem fact73 : ¬(Countable (ℕ → CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact74 : ¬(Countable (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic34 _ _ fact73 («conditional_rule.alexandroff-duplicate-countable» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact75 : ¬(∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic5 _ _ fact73 («conditional_rule.alexandroff-duplicate-countable-chain-condition» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact76 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact74 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact77 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h137 : Countable ℕ := inferInstance
  let : Countable ℕ := h137
  (by
    let X := ℕ
    let h_countable := h137
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact78 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact77 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact79 : FirstCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact78 («conditional_rule.countable-power-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact80 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic64 _ _ _ fact39 fact79 («conditional_rule.alexandroff-duplicate-first-countable» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact81 : ¬(TopologyByExample.KCSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact55 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact82 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic34 _ _ fact81 («conditional_rule.alexandroff-duplicate-kc-space» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact83 : LocallyCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic111 _ _ _ fact64 fact57 («conditional_rule.countable-power-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact84 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact83 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact85 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact56 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact86 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic54 _ _ _ _ fact63 fact47 fact51 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact87 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact75 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact88 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact89 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact40 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact90 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact91 : T0Space (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact90 («conditional_rule.countable-power-t0» (X := (CofiniteTopology ℕ)))
theorem fact92 : T0Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic36 _ _ fact91 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact93 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact43 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact94 : ¬(TopologyByExample.WellFilteredSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact48 («conditional_rule.countable-power-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact95 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic34 _ _ fact94 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact96 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic15 _ _ _ fact92 fact93 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact97 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact98 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact99 : BaireSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact100 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact101 : TopologyByExample.SoberSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensFort)))
theorem fact102 : T1Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact103 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact104 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact103 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact105 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic72 _ _ _ _ fact97 fact102 fact104 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact106 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact105 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact107 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensFort) :=
  propLogic21 _ _ _ fact101 fact106 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact108 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact109 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact110 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic26 _ _ _ fact108 fact109 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact111 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact112 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact109 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact113 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact114 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact115 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic40 _ _ _ fact114 fact111 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.ArensFort)))
theorem fact116 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic12 _ _ fact113 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact117 : T0Space TopologyByExample.ArensFort :=
  propLogic10 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact118 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact119 : T2Space Circle :=
  propLogic10 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact120 : T1Space Circle :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact121 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact122 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact123 : ¬(AlexandrovDiscrete Circle) :=
  propLogic3 _ _ _ fact120 fact122 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact124 : TopologyByExample.KCSpace Circle :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact125 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact126 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic113 _ _ _ _ _ fact125 fact119 fact118 fact121 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact127 : ¬(PrespectralSpace Circle) :=
  propLogic16 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact128 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact129 : CountablyCompactSpace Circle :=
  propLogic10 _ _ fact125 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact130 : RegularSpace Circle :=
  propLogic10 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact131 : BaireSpace Circle :=
  propLogic22 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact132 : TopologyByExample.TDSpace Circle :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact133 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic23 _ _ _ fact132 fact123 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact134 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact135 : LocallyCompactSpace Circle :=
  propLogic53 _ _ _ fact134 fact125 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact136 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic4 _ _ fact135 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact137 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact138 : ¬(Countable Circle) :=
  propLogic106 _ _ _ fact122 fact137 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact139 : TopologyByExample.DSpace Circle :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact140 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact141 : FirstCountableTopology Circle :=
  propLogic4 _ _ fact118 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact142 : TopologicalSpace.SeparableSpace Circle :=
  propLogic53 _ _ _ fact134 fact125 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact143 : T0Space Circle :=
  propLogic53 _ _ _ fact142 fact137 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact144 : SecondCountableTopology Circle :=
  propLogic20 _ _ _ fact118 fact142 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact145 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic87 _ _ _ _ fact143 fact144 fact138 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact146 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic23 _ _ _ fact132 fact123 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact147 : TopologyByExample.SoberSpace Circle :=
  propLogic4 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact148 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic10 _ _ fact124 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact149 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact150 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact151 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic33 _ _ fact150 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact152 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact153 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact152 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact154 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact155 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact156 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact155 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact157 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact158 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact154 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact159 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact160 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic36 _ _ fact159 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact161 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact162 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact161 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact163 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact164 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact163 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact165 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact152 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact166 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact167 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact166 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact168 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact149 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition169 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h284 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h284
theorem fact170 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h285 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition169
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact171 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact153 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact172 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact161 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact173 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact172 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact174 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact175 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact176 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic39 _ _ _ fact174 fact175 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact177 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact149 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact178 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact177 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact179 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact180 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact181 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact180 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact182 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact183 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact182 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact184 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact185 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic36 _ _ fact184 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact186 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h308 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition169
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact187 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h311 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition169
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact188 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic34 _ _ fact179 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact189 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h316 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition169
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact190 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact191 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact192 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition193 : Nonempty TopologyByExample.Telophase := by
  have h324 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h324
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition194 : Nonempty TopologyByExample.NatUpperSpace := by
  have h326 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h326
theorem fact195 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h325 : Nonempty TopologyByExample.Telophase := condition193
  have _h327 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact192 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact196 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic5 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact197 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition193
  have _h333 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact191 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact198 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact199 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact200 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact201 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact202 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic23 _ _ _ fact201 fact192 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact203 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h344 : Nonempty TopologyByExample.Telophase := condition193
  have _h345 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact202 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact204 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact203 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact205 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact206 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h350 : Nonempty TopologyByExample.Telophase := condition193
  have _h351 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic90 _ _ _ _ _ fact205 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact207 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact206 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact208 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact209 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact210 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact211 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact208 fact210 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact212 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact211 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact213 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h362 : Nonempty TopologyByExample.Telophase := condition193
  have _h363 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact190 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact214 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact213 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact215 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact216 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact217 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact218 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact219 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact220 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact216 fact219 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact221 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact220 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact222 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact223 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact222 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact224 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact225 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic26 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact226 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h382 : Nonempty TopologyByExample.Telophase := condition193
  have _h383 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact225 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact227 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact226 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact228 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact229 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h388 : Nonempty TopologyByExample.Telophase := condition193
  have _h389 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact228 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact230 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact229 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact231 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact232 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h394 : Nonempty TopologyByExample.Telophase := condition193
  have _h395 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact231 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact233 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact232 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact234 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact235 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic4 _ _ fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact236 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact237 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact238 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact237 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition239 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := by
  have h408 : Nonempty TopologyByExample.Telophase := condition193
  let : Nonempty TopologyByExample.Telophase := h408
  have h409 : Nonempty TopologyByExample.NatUpperSpace := condition194
  let : Nonempty TopologyByExample.NatUpperSpace := h409
  have h407 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h407
theorem fact240 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h410 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition239
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact241 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic12 _ _ fact205 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact242 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h416 : Nonempty TopologyByExample.Telophase := condition193
  have _h417 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic44 _ _ _ fact241 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact242 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact244 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic23 _ _ _ fact201 fact192 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact245 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h424 : Nonempty TopologyByExample.Telophase := condition193
  have _h425 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic95 _ _ _ _ _ fact244 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact245 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact247 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact248 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic13 _ _ _ fact247 fact236 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact249 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact234 fact248 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact250 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact251 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact252 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic31 _ _ _ fact251 fact228 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact253 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact254 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h440 : Nonempty TopologyByExample.Telophase := condition193
  have _h441 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact253 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact255 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact254 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact256 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic17 _ _ _ fact251 fact217 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact257 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact201 fact256 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact258 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact257 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact259 : T0Space TopologyByExample.Telophase :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact260 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact259 fact251 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact261 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact260 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact262 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h457 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition239
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact263 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h460 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition239
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact264 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h464 : Nonempty TopologyByExample.Telophase := condition193
  have _h465 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic91 _ _ _ _ _ fact252 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic1 _ _ fact264 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact266 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h469 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition239
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact267 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact268 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact269 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic21 _ _ _ fact267 fact268 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact270 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact269 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact271 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic5 _ _ fact270 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact272 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact273 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition274 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h483 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h483
theorem fact275 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h484 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h485 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact273 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact276 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact275 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact277 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact276 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact278 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact277 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact279 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact280 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h496 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h497 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact272 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact281 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact280 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact282 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact281 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact283 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact282 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact284 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact285 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact286 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact287 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact18 fact209 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact288 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact287 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact289 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact286 fact288 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact290 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact285 fact289 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact291 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact290 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact292 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact293 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact292 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact294 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact295 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic47 _ _ _ fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact296 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact295 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact297 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact296 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact298 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact299 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact298 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact300 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact299 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact301 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact300 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact302 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact303 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact302 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact304 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact303 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact305 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact22 fact219 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact306 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact304 fact305 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact307 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact301 fact306 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact308 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact307 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact309 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact310 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact311 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact3 fact247 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact312 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact310 fact311 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact313 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact309 fact312 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact314 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact313 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact315 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h554 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h555 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic27 _ _ _ fact228 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact316 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact315 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact317 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact316 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact318 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact319 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact320 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact319 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact321 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact320 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact322 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h568 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic33 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact323 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact322 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact324 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact323 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact325 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact324 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition326 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h575 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h575
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition327 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h576 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  let : Nonempty TopologyByExample.NatTopScottSpace := h576
  have h574 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h574
theorem fact328 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h577 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition327
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact329 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact21 fact218 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact330 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact303 fact329 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact331 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact300 fact330 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact332 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact331 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact333 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact334 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic47 _ _ _ fact333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact335 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact334 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact335 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact337 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact338 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h599 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h600 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic29 _ _ _ _ _ fact337 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact339 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact338 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact340 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact339 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact341 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic30 _ _ _ fact340 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact342 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact343 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h611 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic33 _ _ fact342 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact344 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact343 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact345 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact344 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact346 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact345 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact347 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h620 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h621 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact27 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact348 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact347 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact349 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact348 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact350 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact349 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact351 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact268 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact352 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact351 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact353 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact354 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact353 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact355 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact25 fact251 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact356 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic51 _ _ _ fact354 fact355 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact357 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact267 fact356 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact358 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact357 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact359 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h641 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition327
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact360 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h644 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition327
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact361 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h650 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h651 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic29 _ _ _ _ _ fact13 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact362 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic49 _ _ _ fact361 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact363 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact364 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic1 _ _ fact363 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact365 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h657 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition327
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact366 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact367 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h664 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h665 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact366 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact368 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact367 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact369 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic5 _ _ fact368 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact370 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact275 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact371 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact370 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact372 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact373 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact280 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact374 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact373 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact375 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition376 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h682 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h682
theorem fact377 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h683 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h684 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic90 _ _ _ _ _ fact375 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact378 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact377 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact379 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact378 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact380 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact381 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact284 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact382 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic61 _ _ _ fact380 fact381 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact383 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact19 fact210 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact384 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact382 fact383 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact385 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact384 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact386 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact387 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact388 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact387 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact389 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic61 _ _ _ fact388 fact301 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact390 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact389 fact305 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact391 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact390 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact392 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact393 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic61 _ _ _ fact392 fact309 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact394 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact393 fact311 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact395 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact394 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact396 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact315 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact397 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact396 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact398 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact399 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h721 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  have _h722 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact398 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact400 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact399 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact401 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact400 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact402 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact322 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact403 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact402 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition404 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h733 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  let : Nonempty TopologyByExample.PosetTwoZeros := h733
  have h734 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  let : Nonempty TopologyByExample.NatTopScottSpace := h734
  have h732 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h732
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition405 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h735 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition404
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h735
  have h731 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h731
theorem fact406 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h736 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition405
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact407 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic61 _ _ _ fact387 fact300 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact408 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact407 fact329 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact409 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact408 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact410 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ fact375 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact411 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h749 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h750 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic44 _ _ _ fact410 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact412 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact411 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact413 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact412 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact414 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact338 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact415 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact414 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact416 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact343 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact417 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact416 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact418 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact347 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact419 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact418 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact420 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h769 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h770 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic41 _ _ _ fact268 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact421 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact420 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact422 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact421 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact423 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact424 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact423 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact425 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic61 _ _ _ fact424 fact267 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact426 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact425 fact355 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact427 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact426 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact428 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h783 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition405
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact429 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h786 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition405
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact430 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact361 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic1 _ _ fact430 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact432 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h793 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition405
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact433 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact434 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact433 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact435 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h799 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h800 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h799
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h799
    let h_countable_bounded := h800
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact436 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact434 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact437 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact438 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h804 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h804
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact439 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact434 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact440 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact441 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact440 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact442 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact443 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact442 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact444 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic8 _ _ _ fact441 fact443 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact445 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact446 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact433 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact447 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact446 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact448 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact449 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h823 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h823
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h823
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact450 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic43 _ _ _ _ fact448 fact433 fact449 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact451 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact452 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h827 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h827
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact453 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact448 fact452 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact454 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact449 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact455 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic31 _ _ _ fact448 fact451 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact456 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact457 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact458 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact459 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic17 _ _ _ fact448 fact433 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact460 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ fact451 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact461 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ fact460 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact462 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ fact445 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact463 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact464 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact465 : ¬(AlexandrovDiscrete TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact466 : ¬(TopologyByExample.CSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact467 : ¬(TopologyByExample.BSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact466 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact468 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact469 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact470 : PreconnectedSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact471 : ¬(DiscreteTopology TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact472 : ¬(Subsingleton TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact471 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact473 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic110 _ _ _ _ fact470 fact469 fact472 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact474 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic58 _ _ _ _ fact468 fact469 fact473 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CodedCylinderSpace.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition475 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h862 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h862
theorem fact476 : ¬(BaireSpace TopologyByExample.CodedCylinderSpace.Point) :=
  have _h863 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition475
  propLogic2 _ _ fact474 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact477 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact478 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact479 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact480 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact481 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic62 _ _ _ _ _ fact478 fact479 fact480 fact464 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact482 : ¬(CompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact463 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact483 : ¬(PrespectralSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact464 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact484 : ¬(Finite TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact482 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact485 : ¬(PreirreducibleSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_preirreducibleSpace
theorem fact486 : ¬(IndiscreteTopology TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact485 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact487 : ¬(TopologyByExample.KCSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact481 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact488 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact482 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact489 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic65 _ _ _ _ fact468 fact478 fact464 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact490 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic15 _ _ _ fact479 fact464 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact491 : TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact492 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic4 _ _ fact469 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact493 : ¬(T2Space TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact490 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact494 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic15 _ _ _ fact479 fact464 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact495 : ¬(ZeroDimensionalSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic8 _ _ _ fact470 fact486 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact496 : PreirreducibleSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact497 : Countable TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact498 : T1Space TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact499 : TopologyByExample.MetacompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic20 _ _ _ fact497 fact498 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact500 : TopologyByExample.CountablyMetacompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact499 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact501 : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact502 : LindelofSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact503 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_compactSpace
theorem fact504 : ¬(CountablyCompactSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic23 _ _ _ fact502 fact503 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact505 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic68 _ _ _ _ fact496 fact500 fact504 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.CofiniteLeftRayRat)) (h1 := h1))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition506 : Nonempty TopologyByExample.CofiniteLeftRayRat := by
  have h908 : Nonempty TopologyByExample.CofiniteLeftRayRat := inferInstance
  exact h908
theorem fact507 : ¬(BaireSpace TopologyByExample.CofiniteLeftRayRat) :=
  have _h909 : Nonempty TopologyByExample.CofiniteLeftRayRat := condition506
  propLogic2 _ _ fact505 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact508 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact509 : TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact508 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact510 : TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact511 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
theorem fact512 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic114 _ _ _ _ _ fact497 fact509 fact510 fact511 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact513 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic40 _ _ _ fact508 fact511 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact514 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayRat) :=
  propLogic2 _ _ fact513 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact515 : FirstCountableTopology TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact501 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact516 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic115 _ _ _ _ fact497 fact508 fact511 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact517 : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact518 : ¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact519 : T0Space TopologyByExample.CofiniteLeftRayRat :=
  propLogic4 _ _ fact498 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact520 : ¬(T2Space TopologyByExample.CofiniteLeftRayRat) :=
  propLogic116 _ _ _ _ fact497 fact508 fact513 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact521 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact522 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact523 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ fact522 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (ℚ)))
theorem fact524 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact523 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact525 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact526 : ¬(PrespectralSpace ℚ) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact527 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ fact526 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℚ)))
theorem fact528 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact527 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact529 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact528 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact530 : BaireSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic7 _ («conditional_rule.alexandroff-duplicate-baire» (X := (ℚ)))
theorem fact531 : BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact530 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact532 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact524 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact533 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact534 : T2Space ℚ :=
  propLogic10 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact535 : TopologyByExample.KCSpace ℚ :=
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact536 : TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic36 _ _ fact535 («conditional_rule.alexandroff-duplicate-kc-space» (X := (ℚ)))
theorem fact537 : T1Space ℚ :=
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact538 : T1Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic36 _ _ fact537 («conditional_rule.alexandroff-duplicate-t1» (X := (ℚ)))
theorem fact539 : FirstCountableTopology ℚ :=
  propLogic4 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact540 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic64 _ _ _ fact537 fact539 («conditional_rule.alexandroff-duplicate-first-countable» (X := (ℚ)))
theorem fact541 : FrechetUrysohnSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic10 _ _ fact540 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact542 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ fact521 («conditional_rule.alexandroff-duplicate-weakly-locally-compact» (X := (ℚ)))
theorem fact543 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic2 _ _ fact542 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact544 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic40 _ _ _ fact541 fact543 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact545 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ _ fact538 fact544 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact546 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic117 _ _ _ fact536 fact545 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact547 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic7 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact548 : TopologyByExample.SoberSpace ℚ :=
  propLogic4 _ _ fact534 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact549 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic21 _ _ _ fact548 fact522 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact550 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ fact549 («conditional_rule.alexandroff-duplicate-core-compact» (X := (ℚ)))
theorem fact551 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact550 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact552 : Countable ℚ := inferInstance
theorem fact553 : Countable (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic36 _ _ fact552 («conditional_rule.alexandroff-duplicate-countable» (X := (ℚ)))
theorem fact554 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact553 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact555 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact538 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact556 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact557 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact558 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ fact557 («conditional_rule.alexandroff-duplicate-compact» (X := (ℚ)))
theorem fact559 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic12 _ _ fact558 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact560 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact559 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact561 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic63 _ _ _ _ fact553 fact540 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact562 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic59 _ _ fact543 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact563 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic12 _ _ fact546 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact564 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic65 _ _ _ _ fact554 fact561 fact524 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact565 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic13 _ _ _ fact554 fact561 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact566 : T2Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic36 _ _ fact534 («conditional_rule.alexandroff-duplicate-t2» (X := (ℚ)))
theorem fact567 : TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic4 _ _ fact566 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact568 : TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact567 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact569 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic4 _ _ fact555 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact570 : T0Space ℚ :=
  propLogic4 _ _ fact537 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact571 : T0Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic36 _ _ fact570 («conditional_rule.alexandroff-duplicate-t0» (X := (ℚ)))
theorem fact572 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact571 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact573 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic59 _ _ fact543 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact574 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic12 _ _ fact573 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact575 : TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic10 _ _ fact568 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact576 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic15 _ _ _ fact572 fact574 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact577 : ¬(BaireSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic1 _ _ fact507 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact578 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic5 _ _ fact512 («conditional_rule.cofinite-point-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact579 : CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic7 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact580 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic1 _ _ fact511 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact581 : TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact509 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact582 : Countable (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact497 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact583 : FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic63 _ _ _ _ fact497 fact515 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact584 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic59 _ _ fact514 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact585 : LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact508 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact586 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic1 _ _ fact518 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact587 : T0Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact519 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact588 : T1Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact498 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact589 : ¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic59 _ _ fact514 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact590 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic31 _ _ _ fact585 fact577 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
theorem fact591 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact592 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic98 _ _ _ fact591 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact593 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact592 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact594 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact595 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact594 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact596 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact595 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact597 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact596 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact598 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact597 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact599 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic7 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact600 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact595 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact601 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact600 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact602 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact603 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic33 _ _ fact602 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact604 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact594 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact605 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact604 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact606 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact607 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic36 _ _ fact606 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact608 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact609 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic36 _ _ fact608 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact610 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact611 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic36 _ _ fact610 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact612 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact613 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact594 («conditional_rule.alexandroff-duplicate-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact614 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact613 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact615 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact605 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact616 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ _ fact602 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact617 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact616 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact618 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact605 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact619 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic60 _ _ _ _ fact609 fact607 fact600 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact620 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact592 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact621 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic15 _ _ _ fact606 fact595 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact622 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic33 _ _ fact621 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact623 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact611 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact624 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic4 _ _ fact610 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact625 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic36 _ _ fact624 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact626 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ _ fact616 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact627 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact626 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact628 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic12 _ _ fact627 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact629 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic15 _ _ _ fact606 fact595 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic34 _ _ fact629 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact631 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic15 _ _ _ fact625 fact628 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact632 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact633 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact632 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact634 : Finite Bool :=
  have h1144 : Finite Bool := inferInstance
  let : Finite Bool := h1144
  (by
    let X := Bool
    let h_finite := h1144
    exact (inferInstance))
theorem fact635 : AlexandrovDiscrete Bool :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact636 : TopologyByExample.BSpace Bool :=
  propLogic10 _ _ fact635 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact637 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact633 fact636 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact638 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1152 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1152
  have h1153 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1152
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1153
  have h1154 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1152
    let h_nontrivial := h1153
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1154
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1152
    let h_nontrivial := h1153
    let h_nonempty := h1154
    exact (inferInstance))
theorem fact639 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact638 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact640 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact639 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact641 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact642 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact641 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact643 : BaireSpace Bool :=
  propLogic4 _ _ fact642 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact644 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact640 fact643 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact645 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact633 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact646 : TopologyByExample.CSpace Bool :=
  propLogic10 _ _ fact636 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact647 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact645 fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact648 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact649 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact650 : CompactSpace Bool :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact651 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact649 fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact652 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact633 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact653 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic10 _ _ fact634 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact654 : PrespectralSpace Bool :=
  propLogic4 _ _ fact653 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact655 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact652 fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact656 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact632 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact657 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact656 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact658 : LocallyCompactSpace Bool :=
  propLogic10 _ _ fact635 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact659 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic4 _ _ fact658 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact660 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact657 fact659 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact661 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1194 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1194
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1194
    exact (not_countable))
theorem fact662 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact661 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact663 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
theorem fact665 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic2 _ _ fact664 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
theorem fact666 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact632 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact667 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact668 : SecondCountableTopology Bool :=
  propLogic10 _ _ fact667 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact669 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact668 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact670 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact666 fact669 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact671 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic66 _ _ fact638 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact672 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic8 _ _ _ fact632 fact671 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact673 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ fact672 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact674 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact673 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact675 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact674 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact676 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact656 fact658 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact677 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact678 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact645 fact677 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact679 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic10 _ _ fact634 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact680 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact678 fact679 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact681 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic40 _ _ _ fact639 fact661 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact682 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact681 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact683 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact677 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact684 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact639 fact683 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact685 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic10 _ _ fact641 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact686 : T2Space Bool :=
  propLogic10 _ _ fact685 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact687 : TopologyByExample.SoberSpace Bool :=
  propLogic4 _ _ fact686 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact688 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact684 fact687 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact689 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact683 fact632 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact690 : TopologyByExample.ScatteredSpace Bool :=
  propLogic10 _ _ fact641 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact691 : T0Space Bool :=
  propLogic10 _ _ fact690 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact692 : TopologyByExample.TDSpace Bool :=
  propLogic17 _ _ _ fact691 fact635 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact693 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact689 fact692 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact694 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact683 fact691 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact695 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact696 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic67 _ _ _ _ _ fact649 fact639 fact666 fact661 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact697 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact696 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact698 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact684 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact699 : TopologyByExample.KCSpace Bool :=
  propLogic4 _ _ fact686 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact700 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic10 _ _ fact699 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact701 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic81 _ _ _ fact698 fact700 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact702 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact703 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact702 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact704 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact705 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic2 _ _ fact704 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact706 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic21 _ _ _ fact703 fact705 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact707 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic12 _ _ fact706 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact708 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic82 _ _ _ fact707 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact709 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact710 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact711 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ fact179 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact712 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact713 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact712 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact714 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact713 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact715 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic15 _ _ _ fact184 fact714 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact716 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact717 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1290 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1289 : T2Space TopologyByExample.OpenLongRay := propLogic10 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact716 h1290
    exact h1289
theorem fact718 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact719 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact720 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic22 _ _ _ fact717 fact719 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact721 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic22 _ _ _ fact720 fact719 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact722 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact721 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact723 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic101 _ _ _ _ fact718 fact722 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact724 : T1Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact717 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact725 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ fact724 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact726 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact725 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact727 : T0Space TopologyByExample.OpenLongRay :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact728 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic36 _ _ fact727 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact729 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact730 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1312 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1311 : T2Space TopologyByExample.LongRay := propLogic10 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact729 h1312
    exact h1311
theorem fact731 : T1Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact732 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact733 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact734 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact733 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact735 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic3 _ _ _ fact731 fact734 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact736 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact730 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact737 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact738 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact739 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact740 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic8 _ _ _ fact738 fact739 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact741 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic16 _ _ _ fact736 fact740 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact742 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic2 _ _ fact741 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact743 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact744 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact743 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact745 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact746 : RegularSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact730 fact745 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact747 : BaireSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact744 fact746 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
theorem fact748 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact731 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact749 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic23 _ _ _ fact748 fact735 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact750 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact736 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact751 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact752 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic22 _ _ _ fact746 fact745 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact753 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact752 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact754 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact755 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ fact754 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact756 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic2 _ _ fact755 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact757 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact731 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
theorem fact758 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic12 _ _ fact751 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact759 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact760 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ fact751 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact761 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic23 _ _ _ fact748 fact735 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact762 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic2 _ _ fact755 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact763 : T0Space TopologyByExample.LongRay :=
  propLogic4 _ _ fact731 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact764 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_coreCompactSpace
theorem fact765 : ¬(LocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact764 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact766 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic2 _ _ fact765 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact767 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic2 _ _ fact765 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact768 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic2 _ _ fact767 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact769 : BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.baire
theorem fact770 : TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.coherent
theorem fact771 : ¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_compact
theorem fact772 : ¬(PrespectralSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic2 _ _ fact765 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact773 : Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := inferInstance
theorem fact774 : TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.sober
theorem fact775 : T0Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic10 _ _ fact774 (fun _ ↦ «conditional_rule.sober-implies-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact776 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic10 _ _ fact774 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact777 : TopologyByExample.DSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic22 _ _ _ fact775 fact776 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact778 : ¬(Finite TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact771 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact779 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.scottTopologySpace
theorem fact780 : ¬(FirstCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic19 _ _ _ _ fact773 fact779 fact765 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact781 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact771 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact782 : ¬(SecondCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic12 _ _ fact780 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact783 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic40 _ _ _ fact779 fact766 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact784 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact785 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic2 _ _ fact784 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact786 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact787 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact786 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact788 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact787 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact789 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact790 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic13 _ _ _ fact787 fact789 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact791 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact790 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact792 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic22 _ _ _ fact788 fact791 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact793 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact794 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact795 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact796 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact786 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact797 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact788 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact798 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact799 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact800 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic87 _ _ _ _ fact799 fact793 fact798 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact801 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact798 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact802 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic23 _ _ _ fact793 fact801 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact803 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic13 _ _ _ fact787 fact789 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact804 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact784 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact805 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact806 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact805 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact807 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact806 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact808 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact800 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact809 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic1 _ _ fact476 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact810 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic1 _ _ fact481 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact811 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact812 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact479 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact813 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact480 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact814 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact478 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact815 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1438 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition475
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact816 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic1 _ _ fact464 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact817 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact477 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact818 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic1 _ _ fact490 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact819 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact491 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact820 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact492 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact821 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1451 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition475
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact822 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1454 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition475
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact823 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic1 _ _ fact494 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact824 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1462 : Countable ℕ := inferInstance
  let : Countable ℕ := h1462
  have h1463 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1463
  (by
    let X := ℕ
    let h_countable := h1462
    let h_infinite := h1463
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact825 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact68 fact824 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact826 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact825 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact827 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact826 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact828 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact829 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic6 _ _ _ fact828 fact49 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact830 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact829 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact831 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact830 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact832 : Countable (CofiniteTopology ℕ) :=
  have h1479 : Countable ℕ := inferInstance
  let : Countable ℕ := h1479
  (by
    let X := ℕ
    let h_countable := h1479
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact833 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1481 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1481
  (by
    let X := ℕ
    let h_infinite := h1481
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact834 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic58 _ _ _ _ fact832 fact38 fact833 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition835 : Nonempty (CofiniteTopology ℕ) := by
  have h1484 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1484
  have h1483 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1484
    exact (inferInstance))
  exact h1483
theorem fact836 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1485 : Nonempty (CofiniteTopology ℕ) := condition835
  propLogic2 _ _ fact834 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact837 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact836 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact838 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact829 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact839 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact840 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact839 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact841 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact61 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact842 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact65 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact843 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact832 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact844 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact828 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact845 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact846 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact845 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact847 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact846 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact848 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact847 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact849 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact850 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1511 : Nonempty (CofiniteTopology ℕ) := condition835
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact851 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact64 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact852 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic54 _ _ _ _ fact61 fact828 fact49 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact853 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact852 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact854 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact77 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact855 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact49 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact856 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact38 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact857 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact856 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact858 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact90 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact859 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1530 : Nonempty (CofiniteTopology ℕ) := condition835
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact860 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1533 : Nonempty (CofiniteTopology ℕ) := condition835
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact861 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact48 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact862 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h1538 : Nonempty (CofiniteTopology ℕ) := condition835
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact863 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact864 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact216 fact22 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact865 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic0 _ _ fact864 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact866 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1548 : Nonempty TopologyByExample.Telophase := condition193
  have _h1549 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact225 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact867 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic1 _ _ fact866 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact868 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact200 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact869 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact870 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact868 fact869 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact871 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic0 _ _ fact870 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact872 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact873 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact201 fact872 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact874 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic0 _ _ fact873 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact875 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact259 fact25 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact876 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic0 _ _ fact875 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition877 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := by
  have h1572 : Nonempty TopologyByExample.Telophase := condition193
  let : Nonempty TopologyByExample.Telophase := h1572
  have h1573 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1573
  have h1571 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := inferInstance
  exact h1571
theorem fact878 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h1574 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition877
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition879 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1582 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1582
  have h1583 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1582
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1583
  have h1581 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1582
    let h_infinite := h1583
    exact (inferInstance))
  exact h1581
theorem fact880 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1580 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h1584 : Nonempty (WithDiscreteTopology ℝ) := condition879
  propLogic25 _ _ _ _ _ fact375 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact881 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic49 _ _ _ fact880 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact882 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic41 _ _ _ fact881 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact883 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic1 _ _ fact882 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact884 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic7 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact885 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact886 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic44 _ _ _ fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact887 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic1 _ _ fact886 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact888 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact889 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact888 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact890 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact891 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact892 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact893 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact894 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact895 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact896 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact892 fact895 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact897 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic51 _ _ _ fact891 fact896 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact898 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic42 _ _ _ fact889 fact897 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact899 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic0 _ _ fact898 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact900 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact901 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact902 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact903 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact904 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact905 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact906 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact904 fact905 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact907 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact906 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact908 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact907 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact909 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact903 fact908 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact910 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact911 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact894 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact912 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact911 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact913 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact912 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact914 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact910 fact913 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact915 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact909 fact914 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact916 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic51 _ _ _ fact901 fact915 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact917 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic42 _ _ _ fact900 fact916 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact918 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic0 _ _ fact917 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact919 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact920 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1654 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1654
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1654
    exact (not_countable))
theorem fact921 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact919 fact920 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact922 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1656 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  propLogic33 _ _ fact921 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact923 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic49 _ _ _ fact922 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact924 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic41 _ _ _ fact923 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact925 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic1 _ _ fact924 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact926 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact927 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic31 _ _ _ fact926 fact885 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact928 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact927 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact929 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic44 _ _ _ fact928 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact930 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic1 _ _ fact929 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact931 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact932 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact919 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact933 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ fact424 fact932 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact934 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic51 _ _ _ fact931 fact933 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact935 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic42 _ _ _ fact926 fact934 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact936 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic0 _ _ fact935 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact937 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic44 _ _ _ fact927 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact938 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic1 _ _ fact937 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact939 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact940 : T2Space ℝ :=
  propLogic10 _ _ fact939 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact941 : T1Space ℝ :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact942 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact943 : PreconnectedSpace ℝ :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact944 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition945 : Nonempty ℝ := by
  have h1693 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1693
theorem fact946 : ¬(Subsingleton ℝ) :=
  have _h1694 : Nonempty ℝ := condition945
  propLogic12 _ _ fact944 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact947 : ¬(DiscreteTopology ℝ) :=
  propLogic45 _ _ _ fact943 fact946 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact948 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic3 _ _ _ fact941 fact947 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact949 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h1698 : Nonempty ℝ := condition945
  have _h1699 : Nonempty ℝ := condition945
  propLogic46 _ _ fact948 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact950 : TopologyByExample.KCSpace ℝ :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact951 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact952 : ¬(IndiscreteTopology ℝ) :=
  propLogic12 _ _ fact951 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact953 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic8 _ _ _ fact943 fact952 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact954 : ¬(PrespectralSpace ℝ) :=
  propLogic16 _ _ _ fact950 fact953 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact955 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic2 _ _ fact954 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact956 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h1712 : Nonempty ℝ := condition945
  have _h1713 : Nonempty ℝ := condition945
  propLogic46 _ _ fact955 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact957 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact958 : BaireSpace ℝ :=
  propLogic4 _ _ fact957 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact959 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact960 : LocallyCompactSpace ℝ :=
  propLogic13 _ _ _ fact943 fact959 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact961 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic10 _ _ fact950 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact962 : BaireSpace (ℝ × ℝ) :=
  have _h1722 : Nonempty ℝ := condition945
  have _h1723 : Nonempty ℝ := condition945
  propLogic105 _ _ _ _ _ fact958 fact960 fact961 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact963 : TopologyByExample.TDSpace ℝ :=
  propLogic4 _ _ fact941 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact964 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic23 _ _ _ fact963 fact948 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact965 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h1730 : Nonempty ℝ := condition945
  have _h1731 : Nonempty ℝ := condition945
  propLogic46 _ _ fact964 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact966 : T2Space (ℝ × ℝ) :=
  propLogic50 _ _ fact940 fact940 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact967 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact966 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact968 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact967 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact969 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1740 : Nonempty ℝ := condition945
  have _h1741 : Nonempty ℝ := condition945
  propLogic46 _ _ fact951 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact970 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h1744 : Nonempty ℝ := condition945
  have _h1745 : Nonempty ℝ := condition945
  propLogic46 _ _ fact954 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact971 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic4 _ _ fact960 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact972 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact971 fact971 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact973 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact974 : ¬(Countable ℝ) :=
  propLogic45 _ _ _ fact973 fact946 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact975 : ¬(Countable (ℝ × ℝ)) :=
  have _h1754 : Nonempty ℝ := condition945
  have _h1755 : Nonempty ℝ := condition945
  propLogic46 _ _ fact974 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact976 : TopologyByExample.DSpace ℝ :=
  propLogic4 _ _ fact941 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact977 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact976 fact976 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact978 : ¬(Finite ℝ) :=
  propLogic12 _ _ fact951 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact979 : ¬(Finite (ℝ × ℝ)) :=
  have _h1764 : Nonempty ℝ := condition945
  have _h1765 : Nonempty ℝ := condition945
  propLogic46 _ _ fact978 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact980 : SecondCountableTopology ℝ :=
  propLogic10 _ _ fact959 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact981 : FirstCountableTopology ℝ :=
  propLogic4 _ _ fact980 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact982 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic50 _ _ fact981 fact981 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact983 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact960 fact960 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact984 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic12 _ _ fact951 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact985 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h1778 : Nonempty ℝ := condition945
  have _h1779 : Nonempty ℝ := condition945
  propLogic46 _ _ fact984 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact986 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic23 _ _ _ fact963 fact948 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact987 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h1784 : Nonempty ℝ := condition945
  have _h1785 : Nonempty ℝ := condition945
  propLogic52 _ _ _ fact986 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact988 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic50 _ _ fact980 fact980 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact989 : TopologyByExample.SoberSpace ℝ :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact990 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact989 fact989 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact991 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact963 fact963 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact992 : T0Space ℝ :=
  propLogic4 _ _ fact941 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact993 : T0Space (ℝ × ℝ) :=
  propLogic50 _ _ fact992 fact992 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact994 : T1Space (ℝ × ℝ) :=
  propLogic50 _ _ fact941 fact941 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact995 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic50 _ _ fact961 fact961 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact996 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1804 : Nonempty ℝ := condition945
  have _h1805 : Nonempty ℝ := condition945
  propLogic46 _ _ fact953 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact997 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact998 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact999 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact998 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1000 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ _ fact997 fact999 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1001 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1812 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1812
theorem fact1002 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1813 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1814 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic24 _ _ _ fact1000 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1003 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact1004 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact1003 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1005 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1819 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1820 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic24 _ _ _ fact1004 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1006 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1007 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact1006 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1008 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1009 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact1008 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1010 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic22 _ _ _ fact1007 fact1009 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1011 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact1012 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic13 _ _ _ fact299 fact1011 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1013 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact1012 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1014 : BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1833 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1834 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic85 _ _ _ _ _ _ _ fact1010 fact300 fact1013 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1015 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1837 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1838 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic24 _ _ _ fact1003 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1016 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact1017 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1841 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1842 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic25 _ _ _ _ _ fact1016 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1018 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1019 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1018 fact381 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1020 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact298 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1021 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1006 fact1020 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1022 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact1007 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1023 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1022 fact301 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1024 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1025 : TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1024 fact1011 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1026 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1027 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact1026 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1028 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic53 _ _ _ fact309 fact299 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1029 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact1028 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1030 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1027 fact1029 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1031 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1007 fact300 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1032 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact1033 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1869 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1870 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic29 _ _ _ _ _ fact1032 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1034 : TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1008 fact1012 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1035 : ¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1875 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  have _h1876 : Nonempty TopologyByExample.NatTopScottSpace := condition326
  propLogic27 _ _ _ fact268 («conditional_rule.product-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1036 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1037 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1036 fact267 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1038 : TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact1009 fact1013 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1039 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1886 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1887 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1886
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1887
  have h1885 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1886
    let h_nonempty := h1887
    exact (inferInstance))
  exact h1885
theorem fact1040 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1888 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1889 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1000 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1041 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1892 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1893 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1004 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1042 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1897 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1897
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact1043 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1898 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1899 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic85 _ _ _ _ _ _ _ fact1042 fact1007 fact1009 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1044 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1902 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1903 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1003 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1045 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1906 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1907 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic48 _ _ _ _ _ fact1016 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1046 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1911 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1911
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1047 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1046 fact1018 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1048 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact1049 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1048 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1050 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1049 fact1006 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1051 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1052 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1051 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1053 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact1052 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1054 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1053 fact1022 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1055 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact1056 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1925 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1926 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1055 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1057 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact1058 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1929 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1057 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1059 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact1055 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1060 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1935 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1936 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1059 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1061 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact1051 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1062 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1061 fact1027 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1063 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact1016 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1064 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1945 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic118 _ _ _ fact1063 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1065 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1052 fact1007 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1066 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact1067 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1951 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1952 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1066 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1955 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic32 _ _ _ _ _ fact1032 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1069 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1961 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1961
  have h1962 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1961
    let h_countable_bounded := h1962
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact1070 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1069 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1071 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1964 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic33 _ _ fact1070 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1072 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic31 _ _ _ fact1072 fact1057 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1074 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1075 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1972 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1973 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1074 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1076 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic17 _ _ _ fact1072 fact1051 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1077 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact997 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1078 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1076 fact1077 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1079 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1072 fact1036 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1080 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1057 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1081 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1986 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1987 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1080 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1082 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact1063 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1083 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1992 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1993 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1082 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1084 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1996 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h1997 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic29 _ _ _ _ _ fact1073 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1085 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2000 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2001 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact998 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1086 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1087 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact1086 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1088 : Nonempty TopologyByExample.SpecRealSpace := by
  have h2007 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h2007
theorem fact1089 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2006 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2008 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic27 _ _ _ fact1087 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1090 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1091 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic2 _ _ fact1090 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1092 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2013 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2014 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic27 _ _ _ fact1091 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1093 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact1094 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1095 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact1094 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1096 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact1097 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact1096 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1098 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h2023 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2024 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic85 _ _ _ _ _ _ _ fact1042 fact1095 fact1097 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1099 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2027 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2028 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic27 _ _ _ fact1090 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1100 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1048 fact1093 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1101 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact1100 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact1102 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact1093 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1103 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1046 fact1102 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1104 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1049 fact1094 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1105 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact1095 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1106 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1053 fact1105 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1107 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1069 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1108 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2047 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2048 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1107 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1109 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2051 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2052 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1057 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1110 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact1111 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1110 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1112 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2057 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2058 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1111 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1113 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2061 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  propLogic33 _ _ fact1086 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1114 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact1073 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1115 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2066 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2067 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic84 _ _ _ fact1114 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1116 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1052 fact1095 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2072 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2073 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic29 _ _ _ _ _ fact1110 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1118 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2076 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic33 _ _ fact1070 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1119 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2079 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2080 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1074 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1120 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1121 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2083 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2084 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic27 _ _ _ fact1120 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1122 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1123 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1072 fact1122 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1124 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2089 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2090 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1080 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1125 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1080 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1126 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2095 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2096 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1125 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1127 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2099 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2100 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic29 _ _ _ _ _ fact1073 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1128 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1129 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic87 _ _ _ _ fact1072 fact1128 fact1107 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1130 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1129 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1131 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2108 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2109 : Nonempty TopologyByExample.SpecRealSpace := condition1088
  propLogic24 _ _ _ fact1130 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1132 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1133 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic21 _ _ _ fact931 fact1132 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1134 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h2115 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h2115
theorem fact1135 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2114 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2116 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic27 _ _ _ fact1133 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1136 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1137 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1136 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1138 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2121 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2122 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic27 _ _ _ fact1137 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1139 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1140 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1141 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic10 _ _ fact1140 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1142 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1143 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic10 _ _ fact1142 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1144 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h2131 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2132 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic85 _ _ _ _ _ _ _ fact1042 fact1141 fact1143 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1145 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2135 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2136 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic27 _ _ _ fact1136 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1146 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1048 fact1139 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1147 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic4 _ _ fact1146 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1148 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1149 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1046 fact1148 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1150 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1049 fact1140 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1151 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1141 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1152 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1053 fact1151 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1153 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2153 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2154 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic24 _ _ _ fact1057 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1154 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1061 fact891 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1155 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1052 fact1141 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1156 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2161 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2162 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic29 _ _ _ _ _ fact1110 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1157 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2165 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2166 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic24 _ _ _ fact1074 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1158 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2169 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2170 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic27 _ _ _ fact1132 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1159 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic22 _ _ _ fact1072 fact931 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1160 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2175 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition1039
  have _h2176 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1134
  propLogic29 _ _ _ _ _ fact1073 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1161 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2179 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2180 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact826 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1162 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2183 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2184 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact830 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1163 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2187 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2188 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic83 _ _ _ _ _ _ _ fact836 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1164 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2191 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2192 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact829 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1165 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact60 fact209 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1166 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic4 _ _ fact1165 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact1167 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact57 fact210 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1168 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact209 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1169 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact61 fact1168 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1170 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact65 fact219 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1171 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact832 fact247 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1172 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2209 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2210 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic27 _ _ _ fact228 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1173 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact78 fact236 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1174 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact64 fact218 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1175 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2217 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2218 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic29 _ _ _ _ _ fact852 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1176 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact77 fact248 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1177 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2223 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2224 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic24 _ _ _ fact49 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1178 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact856 fact256 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1179 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact90 fact251 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1180 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2231 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2232 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic29 _ _ _ _ _ fact48 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1181 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2236 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2236
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1182 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact57 fact1181 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1183 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1184 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1183 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1185 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1184 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1186 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact65 fact1185 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1187 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1188 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact832 fact1187 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1189 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1190 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1189 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1191 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic96 _ _ _ _ fact1187 fact1183 fact1190 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1192 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2253 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2254 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2253
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2254
  have h2252 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2253
    let h_nonempty := h2254
    exact (inferInstance))
  exact h2252
theorem fact1193 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2251 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2255 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1192
  propLogic27 _ _ _ fact1191 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1194 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2260 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2260
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1195 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact1194 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1196 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact78 fact1195 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1197 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact77 fact1194 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1198 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1190 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1199 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact1183 fact1198 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1200 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2270 : Nonempty (CofiniteTopology ℕ) := condition835
  have _h2271 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1192
  propLogic27 _ _ _ fact1199 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1201 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1202 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact90 fact1201 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1203 : Nonempty (CofiniteTopology ℝ) := by
  have h2278 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2279 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2278
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2279
  have h2280 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2278
    let h_uncountable := h2279
    exact (inferInstance))
  let : Infinite ℝ := h2280
  have h2277 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h2278
    let h_uncountable := h2279
    let h_infinite := h2280
    exact (inferInstance))
  exact h2277
theorem fact1204 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2281 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1000 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1205 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2285 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2286 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1004 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1206 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact1207 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2289 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2290 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic85 _ _ _ _ _ _ _ fact1206 fact1007 fact1009 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1208 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2293 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2294 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1003 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1209 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2297 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2298 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic48 _ _ _ _ _ fact1016 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1210 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1211 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1210 fact1018 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1212 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact1213 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1212 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact1214 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1213 fact1006 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1215 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic10 _ _ fact1213 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact1216 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1215 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact1217 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1216 fact1022 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1218 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2314 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2315 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1055 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1219 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1220 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1219 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact1221 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1220 fact1024 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1222 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2323 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2324 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1059 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1223 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h2328 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2329 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2328
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2329
  (by
    let X := ℝ
    let h_continuum := h2328
    let h_uncountable := h2329
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact1224 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2330 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic33 _ _ fact1223 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1225 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2333 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2334 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic118 _ _ _ fact1063 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1226 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1215 fact1007 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1227 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2339 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2340 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1066 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2343 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic32 _ _ _ _ _ fact1032 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1229 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic12 _ _ fact1223 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact1230 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2349 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic33 _ _ fact1229 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1231 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact1232 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact1231 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact1233 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2354 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2355 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1232 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1234 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1219 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact1235 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1234 fact1077 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1236 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact1219 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact1237 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1236 fact1036 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1238 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1219 fact997 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1239 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2368 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1082 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1240 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2372 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2373 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic29 _ _ _ _ _ fact1231 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1241 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2376 : Nonempty (CofiniteTopology ℝ) := condition1203
  have _h2377 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact998 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1242 : Nonempty (OnePoint ℚ) := by
  have h2380 : Nonempty (OnePoint ℚ) := inferInstance
  exact h2380
theorem fact1243 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2381 : Nonempty (OnePoint ℚ) := condition1242
  have _h2382 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1000 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1244 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2385 : Nonempty (OnePoint ℚ) := condition1242
  have _h2386 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1004 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1245 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1246 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic10 _ _ fact1245 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact1247 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact1248 : SigmaCompactSpace ℚ :=
  propLogic10 _ _ fact552 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact1249 : ¬(BaireSpace ℚ) :=
  propLogic108 _ _ _ _ _ fact1247 fact1248 fact534 fact522 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact1250 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic119 _ _ _ _ _ _ _ _ _ _ fact1249 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1251 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2399 : Nonempty (OnePoint ℚ) := condition1242
  have _h2400 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic83 _ _ _ _ _ _ _ fact1250 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1252 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2403 : Nonempty (OnePoint ℚ) := condition1242
  have _h2404 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1003 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1253 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2407 : Nonempty (OnePoint ℚ) := condition1242
  have _h2408 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic48 _ _ _ _ _ fact1016 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1254 : CompactSpace (OnePoint ℚ) :=
  propLogic7 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact1255 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1254 fact1018 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1256 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic73 _ _ _ _ _ _ _ _ _ _ fact522 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1257 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact1256 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact1258 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2419 : Nonempty (OnePoint ℚ) := condition1242
  have _h2420 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1257 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1259 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic76 _ _ _ _ fact549 («conditional_rule.one-point-compactification-core-compact» (X := (ℚ)))
theorem fact1260 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2425 : Nonempty (OnePoint ℚ) := condition1242
  have _h2426 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic24 _ _ _ fact1259 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1261 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2429 : Nonempty (OnePoint ℚ) := condition1242
  have _h2430 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1055 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1262 : T1Space (OnePoint ℚ) :=
  propLogic36 _ _ fact537 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact1263 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact1264 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1263 fact1024 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1265 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2439 : Nonempty (OnePoint ℚ) := condition1242
  have _h2440 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1059 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1266 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact1267 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2443 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic33 _ _ fact1266 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1268 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2446 : Nonempty (OnePoint ℚ) := condition1242
  have _h2447 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic118 _ _ _ fact1063 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1269 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2450 : Nonempty (OnePoint ℚ) := condition1242
  have _h2451 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic84 _ _ _ fact1256 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1270 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2454 : Nonempty (OnePoint ℚ) := condition1242
  have _h2455 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1066 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1271 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2458 : Nonempty (OnePoint ℚ) := condition1242
  have _h2459 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic32 _ _ _ _ _ fact1032 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1272 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic12 _ _ fact1266 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact1273 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2464 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic33 _ _ fact1272 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1274 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic77 _ _ _ _ _ _ _ _ _ _ fact534 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1275 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1274 fact1008 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1276 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic4 _ _ fact1262 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact1277 : TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1276 fact1077 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1278 : T0Space (OnePoint ℚ) :=
  propLogic36 _ _ fact570 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact1279 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1278 fact1036 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1280 : T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1262 fact997 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1281 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2481 : Nonempty (OnePoint ℚ) := condition1242
  have _h2482 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact1082 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1282 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ fact534 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1283 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic22 _ _ _ fact1282 fact1009 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1284 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2489 : Nonempty (OnePoint ℚ) := condition1242
  have _h2490 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic27 _ _ _ fact998 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1285 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact1256 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact1286 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic2 _ _ fact1285 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1287 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2498 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2498
theorem fact1288 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2497 : Nonempty (OnePoint ℚ) := condition1242
  have _h2499 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1286 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1289 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2502 : Nonempty (OnePoint ℚ) := condition1242
  have _h2503 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic83 _ _ _ _ _ _ _ fact1250 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1290 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2506 : Nonempty (OnePoint ℚ) := condition1242
  have _h2507 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1285 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1291 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact1292 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2510 : Nonempty (OnePoint ℚ) := condition1242
  have _h2511 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic48 _ _ _ _ _ fact1291 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1293 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1294 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1254 fact1293 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1295 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2516 : Nonempty (OnePoint ℚ) := condition1242
  have _h2517 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1257 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1296 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2520 : Nonempty (OnePoint ℚ) := condition1242
  have _h2521 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1259 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1297 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact1298 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1299 : Countable ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1297 fact1298 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1300 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1301 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1263 fact1300 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1302 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2528 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic33 _ _ fact1266 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1303 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2531 : Nonempty (OnePoint ℚ) := condition1242
  have _h2532 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic84 _ _ _ fact1256 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1304 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic12 _ _ fact1291 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1305 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2537 : Nonempty (OnePoint ℚ) := condition1242
  have _h2538 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic27 _ _ _ fact1304 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1306 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic2 _ _ fact1266 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact1307 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic23 _ _ _ fact1276 fact1306 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
theorem fact1308 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2545 : Nonempty (OnePoint ℚ) := condition1242
  have _h2546 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic29 _ _ _ _ _ fact1307 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1309 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2549 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic33 _ _ fact1272 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1310 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1311 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1310 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1312 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1311 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1313 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic13 _ _ _ fact1312 fact1300 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1314 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1274 fact1313 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1315 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1316 : T0Space ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1278 fact1315 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1317 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1313 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1318 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1282 fact1317 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1319 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2566 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2567 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact366 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1320 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2570 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2571 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact273 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1321 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact1322 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2574 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2575 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic97 _ _ _ _ _ _ _ fact1321 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1323 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2578 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2579 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact272 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1324 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2582 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2583 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic90 _ _ _ _ _ fact375 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1325 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1326 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact1325 fact11 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1327 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact388 fact22 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1328 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact392 fact3 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1329 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact910 fact869 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1330 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2596 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2597 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact398 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1331 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2600 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  propLogic33 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1332 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2603 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2604 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic94 _ _ _ fact14 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1333 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact387 fact21 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2609 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2610 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact410 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1335 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2613 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2614 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact337 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1336 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2617 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  propLogic33 _ _ fact342 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1337 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2620 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2621 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact27 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1338 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic17 _ _ _ fact424 fact386 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1339 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact1338 fact872 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1340 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact424 fact25 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1341 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1342 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1343 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ fact1342 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1344 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic103 _ _ _ _ fact392 fact1341 fact1343 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1345 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2634 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2635 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact1344 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1346 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2638 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2639 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact15 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1347 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2642 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2643 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact13 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1348 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic12 _ _ fact15 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1349 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic15 _ _ _ fact25 fact1348 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1350 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2650 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2651 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact1349 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1351 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h2655 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h2655
theorem fact1352 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2654 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2656 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic41 _ _ _ fact785 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1353 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact902 fact786 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1354 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact423 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1355 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h2663 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2664 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic92 _ _ _ _ _ _ _ fact1354 fact788 fact791 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1356 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact903 fact787 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1357 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2669 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2670 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic90 _ _ _ _ _ fact375 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1358 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact380 fact795 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1359 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact1325 fact796 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1360 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact388 fact797 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1361 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact910 fact789 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1362 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2681 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  propLogic33 _ _ fact784 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1363 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2684 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2685 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic94 _ _ _ fact802 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1364 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact387 fact788 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1365 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2690 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2691 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic44 _ _ _ fact410 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1366 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic13 _ _ _ fact1356 fact1361 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1367 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic20 _ _ _ fact423 fact424 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1368 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact1367 fact790 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1369 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2700 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2701 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic41 _ _ _ fact805 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1370 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact424 fact799 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1371 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2706 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2707 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic41 _ _ _ fact806 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1372 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2710 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2711 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic41 _ _ _ fact807 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1373 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact1367 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1374 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic61 _ _ _ fact1373 fact791 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1375 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2718 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h2719 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1351
  propLogic41 _ _ _ fact808 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1376 : CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1182 fact1293 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1377 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1310 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1378 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact1377 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1379 : TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1186 fact1378 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1380 : Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1188 fact1298 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1381 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2733 : Nonempty (CofiniteTopology ℕ) := condition835
  let : Nonempty (CofiniteTopology ℕ) := h2733
  have h2734 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1192
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2734
  have h2732 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2732
theorem fact1382 : ¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2735 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1381
  have _h2736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1193 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1383 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1310 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1384 : FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1196 fact1383 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1385 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic13 _ _ _ fact1298 fact1383 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1386 : SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1197 fact1385 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1387 : ¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2747 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1381
  have _h2748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact1200 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1388 : T0Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1202 fact1315 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1389 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact1390 : ¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2753 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1381
  have _h2754 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic27 _ _ _ fact1389 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1391 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1392 : Nonempty TopologyByExample.RealScottSpace := by
  have h2757 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h2757
theorem fact1393 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2758 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2759 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic120 _ _ _ _ _ _ _ fact1391 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1394 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2762 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2763 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic93 _ _ _ _ _ fact1016 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1395 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1396 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic10 _ _ fact1395 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1397 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact1396 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1398 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic61 _ _ _ fact1397 fact1022 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1399 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2772 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic44 _ _ _ fact885 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1400 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic61 _ _ _ fact889 fact1027 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1401 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2778 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2779 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic94 _ _ _ fact1063 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1402 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic61 _ _ _ fact1396 fact1007 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1403 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2784 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2785 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic44 _ _ _ fact928 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1404 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1405 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2788 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic44 _ _ _ fact1404 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1406 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic61 _ _ _ fact926 fact1036 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1407 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic12 _ _ fact885 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1408 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2796 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic44 _ _ _ fact1407 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1409 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2800 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic41 _ _ _ fact1082 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1410 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2804 : Nonempty TopologyByExample.RealScottSpace := condition1392
  have _h2805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition1001
  propLogic95 _ _ _ _ _ fact927 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1411 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2808 : Nonempty TopologyByExample.Telophase := condition193
  have _h2809 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact366 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1412 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2812 : Nonempty TopologyByExample.Telophase := condition193
  have _h2813 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact273 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1413 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2816 : Nonempty TopologyByExample.Telophase := condition193
  have _h2817 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact272 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1414 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2820 : Nonempty TopologyByExample.Telophase := condition193
  have _h2821 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic90 _ _ _ _ _ fact205 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1415 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact208 fact19 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1416 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2826 : Nonempty TopologyByExample.Telophase := condition193
  have _h2827 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact190 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1417 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2830 : Nonempty TopologyByExample.Telophase := condition193
  have _h2831 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact398 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1418 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2834 : Nonempty TopologyByExample.Telophase := condition193
  propLogic33 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1419 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2837 : Nonempty TopologyByExample.Telophase := condition193
  have _h2838 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact241 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1420 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2841 : Nonempty TopologyByExample.Telophase := condition193
  have _h2842 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact337 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1421 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2845 : Nonempty TopologyByExample.Telophase := condition193
  propLogic33 _ _ fact342 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1422 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2848 : Nonempty TopologyByExample.Telophase := condition193
  have _h2849 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact27 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2852 : Nonempty TopologyByExample.Telophase := condition193
  have _h2853 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact13 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1424 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact1425 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2856 : Nonempty TopologyByExample.Telophase := condition193
  have _h2857 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic97 _ _ _ _ _ _ _ fact1424 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1426 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic23 _ _ _ fact209 fact231 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1427 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2862 : Nonempty TopologyByExample.Telophase := condition193
  have _h2863 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic94 _ _ _ fact1426 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1428 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic61 _ _ _ fact215 fact218 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1429 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1430 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2868 : Nonempty TopologyByExample.Telophase := condition193
  have _h2869 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact1429 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1431 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic12 _ _ fact1429 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1432 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2874 : Nonempty TopologyByExample.Telophase := condition193
  have _h2875 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact1431 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1433 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic12 _ _ fact1431 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1434 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic15 _ _ _ fact251 fact1433 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1435 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2882 : Nonempty TopologyByExample.Telophase := condition193
  have _h2883 : Nonempty TopologyByExample.NatUpperSpace := condition194
  propLogic41 _ _ _ fact1434 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1436 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1437 : FrechetUrysohnSpace ℚ :=
  propLogic10 _ _ fact539 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact1438 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact521 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1439 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic40 _ _ _ fact1437 fact1438 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact1440 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic3 _ _ _ fact537 fact1439 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
theorem fact1441 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic2 _ _ fact522 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1442 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic2 _ _ fact1441 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1443 : TopologyByExample.CoherentSpace ℚ :=
  propLogic4 _ _ fact535 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1444 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact1445 : CompletelyRegularSpace ℚ :=
  propLogic10 _ _ fact1245 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1446 : TopologyByExample.DSpace ℚ :=
  propLogic4 _ _ fact537 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1447 : ¬(Finite ℚ) :=
  propLogic12 _ _ fact1444 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact1448 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic12 _ _ fact557 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1449 : RegularSpace ℚ :=
  propLogic10 _ _ fact533 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic65 _ _ _ _ fact552 fact539 fact522 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (ℚ)))
theorem fact1451 : SecondCountableTopology ℚ :=
  propLogic13 _ _ _ fact552 fact539 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact1452 : TopologyByExample.TDSpace ℚ :=
  propLogic4 _ _ fact537 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1453 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic10 _ _ fact535 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1454 : ZeroDimensionalSpace ℚ :=
  propLogic53 _ _ _ fact552 fact1445 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1455 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1456 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2923 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2923
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1457 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1456 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1458 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact1201 fact1456 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1459 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1460 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1459 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ fact1189 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1462 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic115 _ _ _ _ fact1187 fact1184 fact1189 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1463 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact1462 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1464 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact1460 fact1457 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1465 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ fact1187 fact1464 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1466 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic7 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1467 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1468 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1467 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1469 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1466 fact1468 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1470 : BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic42 _ _ _ fact372 fact1469 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1471 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1181 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1472 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1473 : CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1471 fact1472 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1474 : CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic42 _ _ _ fact385 fact1473 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1475 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1185 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1476 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1477 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ fact1476 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1478 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1477 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1479 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1475 fact1478 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1480 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic42 _ _ _ fact391 fact1479 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1481 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1187 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1482 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1483 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic61 _ _ _ fact1482 fact1467 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1484 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1481 fact1483 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1485 : Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic42 _ _ _ fact395 fact1484 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1486 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic44 _ _ _ fact397 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1487 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic44 _ _ _ fact422 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1488 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact1201 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1489 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1490 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1491 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic80 _ _ _ fact1488 fact1490 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1492 : T0Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic42 _ _ _ fact427 fact1491 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1493 : ¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic44 _ _ _ fact428 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1494 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1495 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1496 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact1497 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic104 _ _ _ _ fact1494 fact1495 fact1496 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1498 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1497 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1499 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact302 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1500 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1501 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact1499 fact1500 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1502 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1499 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1503 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1500 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1504 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact1502 fact1503 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1505 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1506 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact286 fact1505 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1507 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1508 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1499 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1509 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1500 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1510 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact1508 fact1509 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1511 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1503 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1512 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact1511 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1513 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact304 fact1512 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1514 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1496 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1515 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact294 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1516 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact1515 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1517 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact302 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1518 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact1495 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1519 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact1517 fact1518 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1520 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1521 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact292 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1522 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1521 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1523 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact1520 fact1522 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1524 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic45 _ _ _ fact1508 fact1523 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1525 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact1524 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1526 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact303 fact1511 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact333 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1528 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact310 fact1517 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1529 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact1528 fact1495 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1530 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact1531 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact1530 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1532 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic80 _ _ _ fact354 fact1494 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1533 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1534 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact1533 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1535 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact1520 fact1534 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1536 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact353 fact1535 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1537 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact1536 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1538 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1539 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact1520 fact310 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1540 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic6 _ _ _ fact1539 fact1521 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1541 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic31 _ _ _ fact1538 fact1540 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1542 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact1541 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1543 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic24 _ _ _ fact1523 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1544 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact353 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1545 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1546 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1545 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1547 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1548 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic13 _ _ _ fact1545 fact1547 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1549 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1548 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1550 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic22 _ _ _ fact1546 fact1549 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1551 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact1544 fact1550 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1552 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1553 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact286 fact1552 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1554 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1555 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic4 _ _ fact1554 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1556 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact1517 fact1555 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1557 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1558 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact1502 fact1557 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1559 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic13 _ _ _ fact1545 fact1547 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1560 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact1558 fact1559 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1561 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact1528 fact1554 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1562 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1563 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic80 _ _ _ fact354 fact1562 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1564 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1565 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1564 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1566 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1565 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1567 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1566 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1568 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1565 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1569 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1568 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1570 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1569 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1571 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1568 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1572 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1573 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact1572 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1574 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic80 _ _ _ fact285 fact1573 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1575 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1564 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1576 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1575 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1577 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1565 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1578 : ¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1577 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1579 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1580 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1581 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1580 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1582 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic70 _ _ _ _ _ fact1579 fact1573 fact1581 fact1565 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1583 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1582 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1584 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic80 _ _ _ fact309 fact1579 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1585 : TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic80 _ _ _ fact1011 fact1581 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1586 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ fact1575 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1587 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1586 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1588 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic20 _ _ _ fact1572 fact1580 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1589 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1564 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1590 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact1588 fact1589 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1591 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact1590 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1592 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1593 : ¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1565 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1594 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ fact1575 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1595 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1594 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1596 : ¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic71 _ _ _ fact1588 fact1589 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1597 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ _ _ fact1579 fact1596 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1598 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1597 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1599 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic12 _ _ fact1591 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1600 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1599 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1601 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact1602 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic27 _ _ _ fact1601 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1603 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic24 _ _ _ fact268 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1604 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic4 _ _ fact1580 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1605 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic80 _ _ _ fact267 fact1604 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1606 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic20 _ _ _ fact1572 fact1580 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1607 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact1606 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1608 : TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic80 _ _ _ fact1013 fact1607 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1609 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact269 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1610 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact275 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1611 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1610 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1612 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact280 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1613 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1612 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1614 : Nonempty TopologyByExample.KhalimskyLine := by
  have h3189 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h3189
theorem fact1615 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3190 : Nonempty TopologyByExample.KhalimskyLine := condition1614
  have _h3191 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic48 _ _ _ _ _ fact1291 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1616 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact1615 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1617 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1616 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1618 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3198 : Nonempty TopologyByExample.KhalimskyLine := condition1614
  have _h3199 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact294 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1619 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact1618 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1620 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1619 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1621 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact304 fact1378 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1622 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact1621 fact305 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1623 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact301 fact1622 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1624 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact310 fact1298 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1625 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact1624 fact311 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1626 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact309 fact1625 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1627 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact315 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1628 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1627 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1629 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact319 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1630 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact322 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1631 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1630 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1632 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact303 fact1377 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1633 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact1632 fact329 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1634 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact300 fact1633 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1635 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3234 : Nonempty TopologyByExample.KhalimskyLine := condition1614
  have _h3235 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic24 _ _ _ fact333 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1636 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic44 _ _ _ fact1635 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1637 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1636 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1638 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact338 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1639 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1638 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1640 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact343 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1641 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1640 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1642 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact347 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1643 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1642 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1644 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic47 _ _ _ fact268 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1645 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact354 fact1315 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1646 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic42 _ _ _ fact1645 fact355 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1647 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic51 _ _ _ fact267 fact1646 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1648 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic41 _ _ _ fact361 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1649 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic49 _ _ _ fact1648 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1650 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1651 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h3265 : Nonempty TopologyByExample.KhalimskyLine := condition1614
  have _h3266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1287
  propLogic85 _ _ _ _ _ _ _ fact1544 fact1377 fact1317 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1652 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1650 fact1651 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1653 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic49 _ _ _ fact1615 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1654 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic49 _ _ _ fact1618 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1655 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1656 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1655 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1657 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1311 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1658 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1508 fact1657 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1659 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1656 fact1658 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1660 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1661 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1660 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1662 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1661 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1663 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1662 fact1621 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1664 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1665 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1664 fact1624 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1666 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1667 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1666 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1668 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1669 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1668 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1670 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1660 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1671 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1517 fact1383 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1672 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1670 fact1671 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1673 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic23 _ _ _ fact1655 fact1668 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1674 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1673 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1675 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1661 fact1632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1676 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic49 _ _ _ fact1635 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1677 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1678 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1502 fact1312 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1679 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1557 fact1300 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1680 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic13 _ _ _ fact1678 fact1679 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1681 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1677 fact1680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1682 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic13 _ _ _ fact1664 fact1670 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1683 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1528 fact1385 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1684 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1682 fact1683 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1685 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1686 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic31 _ _ _ fact1685 fact1666 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1687 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact1686 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1688 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1687 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1689 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1685 fact1645 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1690 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1691 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1690 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1692 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic12 _ _ fact1690 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1693 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1692 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1694 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1695 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic12 _ _ fact1692 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1696 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic15 _ _ _ fact1685 fact1695 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1697 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1696 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1698 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic47 _ _ _ fact1424 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1699 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact217 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1700 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact1699 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1701 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1700 fact1678 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1702 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic49 _ _ _ fact1615 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1703 : ¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic49 _ _ _ fact1618 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1704 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact219 fact1621 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1705 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact247 fact1624 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1706 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact236 fact1671 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1707 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact218 fact1632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1708 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1709 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact1708 fact1680 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1710 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact248 fact1683 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1711 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic51 _ _ _ fact251 fact1645 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1712 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic41 _ _ _ fact1352 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1713 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact1699 fact1353 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1714 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact1424 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1715 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact1700 fact1356 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1716 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic41 _ _ _ fact1357 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1717 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact1168 fact1359 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1718 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact219 fact1360 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1719 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact228 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1720 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic41 _ _ _ fact1362 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1721 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact1426 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1722 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact218 fact1364 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1723 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact1708 fact1366 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1724 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact253 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1725 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic41 _ _ _ fact1369 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1726 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic42 _ _ _ fact251 fact1370 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1727 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact1429 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1728 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact1431 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1729 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact252 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1730 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic44 _ _ _ fact1434 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1731 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact1732 : ¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic27 _ _ _ fact1731 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1733 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic35 _ _ fact534 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact1734 : TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic80 _ _ _ fact794 fact1733 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1735 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact1736 : ¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic27 _ _ _ fact1735 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1737 : ¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic24 _ _ _ fact798 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1738 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic7 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact1739 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic37 _ _ _ fact534 fact1449 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact1740 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic10 _ _ fact1739 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1741 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic22 _ _ _ fact1738 fact1740 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1742 : TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic80 _ _ _ fact789 fact1741 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1743 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic38 _ _ fact533 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact1744 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic80 _ _ _ fact803 fact1743 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1745 : T0Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic80 _ _ _ fact799 fact1738 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1746 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic80 _ _ _ fact791 fact1740 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1747 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact1424 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1748 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact903 fact1700 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1749 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic44 _ _ _ fact375 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1750 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact380 fact210 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1751 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact388 fact219 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1752 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact392 fact247 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1753 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic41 _ _ _ fact228 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1754 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact892 fact236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1755 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact387 fact218 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1756 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact903 fact910 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1757 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact1756 fact1708 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1758 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact392 fact892 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1759 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact1758 fact248 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1760 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic42 _ _ _ fact424 fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1761 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact375 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1762 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact892 fact891 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1763 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact1756 fact901 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1764 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact1758 fact890 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1765 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic80 _ _ _ fact424 fact931 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1766 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic49 _ _ _ fact1761 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1767 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic47 _ _ _ fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1768 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ fact889 fact1762 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1769 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ fact900 fact1763 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1770 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ fact888 fact1764 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1771 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic47 _ _ _ fact928 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1772 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic51 _ _ _ fact926 fact1765 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1773 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic47 _ _ _ fact927 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1774 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1775 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic47 _ _ _ fact1774 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1776 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1777 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact1776 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1778 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic10 _ _ fact1777 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1779 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic4 _ _ fact1778 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1780 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic80 _ _ _ fact388 fact1779 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1781 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic51 _ _ _ fact1397 fact1780 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1782 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic47 _ _ _ fact885 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1783 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1784 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic27 _ _ _ fact1783 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1785 : ¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic49 _ _ _ fact1784 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1786 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1787 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic80 _ _ _ fact1756 fact1786 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1788 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic51 _ _ _ fact900 fact1787 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1789 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic12 _ _ fact1783 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1790 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic27 _ _ _ fact1789 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1791 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic49 _ _ _ fact1790 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1792 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1793 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic80 _ _ _ fact424 fact1792 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1794 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic51 _ _ _ fact926 fact1793 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1795 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h3524 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3524
  have h3525 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3524
    exact (inferInstance))
  let : Nonempty Bool := h3525
  have h3523 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h3524
    let h_nonempty := h3525
    exact (inferInstance))
  exact h3523
theorem fact1796 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3526 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3527 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact366 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1797 : ¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1796 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1798 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3532 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3533 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact273 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1799 : ¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1798 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1800 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3538 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3539 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact272 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1801 : ¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1800 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1802 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact1803 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3544 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3545 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic90 _ _ _ _ _ fact1802 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1804 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1803 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1805 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h3553 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3553
  have h3554 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3553
    exact (inferInstance))
  let : Nonempty Bool := h3554
  (by
    let I := Bool
    let h_nontrivial := h3553
    let h_nonempty := h3554
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact1806 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact1805 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1807 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact1806 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1808 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3557 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3558 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact1807 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1809 : ¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1808 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1810 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact1811 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3563 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3564 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact1810 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1812 : ¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1811 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1813 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact1814 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact1813 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1815 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact1814 fact22 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1816 : TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic51 _ _ _ fact1105 fact1815 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1817 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact1818 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact1817 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1819 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ fact1805 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1820 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic26 _ _ _ fact1818 fact1819 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1821 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3583 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3584 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact1820 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1822 : ¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1821 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1823 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic22 _ _ _ fact1122 fact1097 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1824 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact1825 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact1824 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1826 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact1825 fact869 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1827 : TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic51 _ _ _ fact1823 fact1826 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1828 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3598 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3599 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact398 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1829 : ¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1828 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1830 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3604 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  propLogic33 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1831 : ¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1830 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1832 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ fact1802 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1833 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3611 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3612 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic44 _ _ _ fact1832 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1834 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1833 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1835 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3617 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3618 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact337 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1836 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1835 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1837 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3623 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  propLogic33 _ _ fact342 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1838 : ¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1839 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3628 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3629 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic41 _ _ _ fact27 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1840 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1839 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1841 : ¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic47 _ _ _ fact1120 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1842 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic4 _ _ fact1824 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1843 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic61 _ _ _ fact1842 fact25 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1844 : T0Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic51 _ _ _ fact1122 fact1843 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1845 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic12 _ _ fact1120 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1846 : ¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic47 _ _ _ fact1845 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1847 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3646 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1795
  have _h3647 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition274
  propLogic91 _ _ _ _ _ fact13 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1848 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic49 _ _ _ fact1847 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1849 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact893 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1850 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact1849 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1851 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1852 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact1850 fact1851 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1853 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h3660 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h3660
theorem fact1854 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h3659 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h3661 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1853
  propLogic85 _ _ _ _ _ _ _ fact1354 fact1546 fact1549 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1855 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic42 _ _ _ fact1650 fact1854 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1856 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic42 _ _ _ fact1852 fact1855 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1857 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h3668 : Nonempty TopologyByExample.PosetTwoZeros := condition376
  have _h3669 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1853
  propLogic25 _ _ _ _ _ fact375 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1858 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic41 _ _ _ fact1857 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1859 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic41 _ _ _ fact1858 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1860 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic44 _ _ _ fact1666 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1861 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic41 _ _ _ fact1860 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1862 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact895 fact891 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1863 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact892 fact1555 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1864 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic42 _ _ _ fact1670 fact1863 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1865 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic42 _ _ _ fact1862 fact1864 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1866 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact908 fact913 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1867 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact1866 fact901 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1868 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact903 fact1545 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1869 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact910 fact1547 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1870 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic13 _ _ _ fact1868 fact1869 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1871 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic42 _ _ _ fact1677 fact1870 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1872 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic42 _ _ _ fact1867 fact1871 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1873 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact921 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1874 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic44 _ _ _ fact1873 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1875 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic44 _ _ _ fact1687 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1876 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic41 _ _ _ fact1875 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1877 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic42 _ _ _ fact932 fact931 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1878 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic22 _ _ _ fact424 fact1562 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1879 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic42 _ _ _ fact1685 fact1878 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1880 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic42 _ _ _ fact1877 fact1879 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1881 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic44 _ _ _ fact1686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1882 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic41 _ _ _ fact1881 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1883 : Nonempty Circle := by
  have h3721 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h3721
theorem fact1884 : BaireSpace (Circle × Circle) :=
  have _h3722 : Nonempty Circle := condition1883
  have _h3723 : Nonempty Circle := condition1883
  propLogic105 _ _ _ _ _ fact131 fact135 fact148 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1885 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic35 _ _ fact99 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1886 : BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1884 fact1885 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1887 : T2Space (Circle × Circle) :=
  propLogic50 _ _ fact119 fact119 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1888 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic4 _ _ fact1887 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1889 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic4 _ _ fact1888 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1890 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic74 _ _ _ _ _ _ _ _ _ _ fact100 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1891 : TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1889 fact1890 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1892 : CompactSpace (Circle × Circle) :=
  propLogic50 _ _ fact125 fact125 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1893 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic7 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact1894 : CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1892 fact1893 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1895 : ¬(Countable (Circle × Circle)) :=
  have _h3746 : Nonempty Circle := condition1883
  have _h3747 : Nonempty Circle := condition1883
  propLogic46 _ _ fact138 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1896 : ¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ fact1895 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1897 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic50 _ _ fact139 fact139 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1898 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic36 _ _ fact102 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1899 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1898 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1900 : TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1897 fact1899 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1901 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1902 : ¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic27 _ _ _ fact1901 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1903 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic50 _ _ fact132 fact132 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1904 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic4 _ _ fact1898 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1905 : TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1903 fact1904 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1906 : T0Space (Circle × Circle) :=
  propLogic50 _ _ fact143 fact143 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1907 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic36 _ _ fact117 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1908 : T0Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1906 fact1907 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1909 : T1Space (Circle × Circle) :=
  propLogic50 _ _ fact120 fact120 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1910 : T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1909 fact1898 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1911 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic50 _ _ fact148 fact148 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
theorem fact1912 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic79 _ _ _ _ _ _ _ _ _ _ fact100 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1913 : TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic80 _ _ _ fact1911 fact1912 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1914 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact1851 fact1652 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1915 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic47 _ _ _ fact1136 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1916 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic49 _ _ _ fact1653 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1917 : ¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic49 _ _ _ fact1654 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1918 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact1151 fact1663 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1919 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact1920 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact1919 fact1665 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1921 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact891 fact1672 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1922 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact1141 fact1675 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1923 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact901 fact1681 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1924 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact890 fact1684 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1925 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic51 _ _ _ fact931 fact1689 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1926 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact1851 fact1650 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1927 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1550 fact1926 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1928 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact1139 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1929 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1655 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1930 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact1928 fact1929 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1931 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1552 fact1930 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1932 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1933 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact1655 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1934 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact1148 fact1933 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1935 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1932 fact1934 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1936 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact1666 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1937 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic49 _ _ _ fact1936 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1938 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact891 fact1670 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1939 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1555 fact1938 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1940 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact901 fact1677 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1941 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1559 fact1940 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1942 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact890 fact1682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1943 : SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1554 fact1942 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1944 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact1687 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1945 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic49 _ _ _ fact1944 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1946 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic42 _ _ _ fact931 fact1685 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1947 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic51 _ _ _ fact1562 fact1946 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1948 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic41 _ _ _ fact1686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1949 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic49 _ _ _ fact1948 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1950 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact1951 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1950 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1952 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ _ fact1489 fact1951 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1953 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1954 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic23 _ _ _ fact1953 fact1952 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1955 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic2 _ _ fact1954 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1956 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact1957 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1489 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1958 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact1482 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1959 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ fact1956 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1960 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ fact1956 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1961 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic23 _ _ _ fact1953 fact1952 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1962 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact1963 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1964 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic12 _ _ fact1963 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1965 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ fact1962 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1966 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic15 _ _ _ fact1490 fact1964 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
