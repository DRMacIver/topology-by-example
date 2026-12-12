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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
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
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.MADLabelled
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
public import TopologyByExample.Theorems.MultipleOriginArcs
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
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TriageBatch3Theorems
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact1 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic0 _ _ _ fact0 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact2 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact3 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact4 : Countable (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact3 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact5 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact6 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic4 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact7 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic1 _ _ fact6 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact8 : BaireSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact9 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact10 : T1Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact9 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact11 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact12 : PrespectralSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact11 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact13 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact14 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact15 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact16 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact17 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic7 _ _ _ _ fact14 fact3 fact16 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact18 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic8 _ _ fact17 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact19 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic9 _ _ _ _ _ _ fact4 fact10 fact8 fact12 fact18 (fun _ _ _ _ _ ↦ «conditional_rule.countable-t1-baire-coherent-compact-open-basis-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact20 : CompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact14 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact21 : CountablyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic10 _ _ fact14 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact22 : ¬(RegularSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic11 _ _ _ fact21 fact15 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact23 : ¬(CompletelyRegularSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact24 : ¬(CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic8 _ _ fact23 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact25 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic10 _ _ fact11 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact26 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact25 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact27 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact26 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact28 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact29 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact30 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic8 _ _ fact29 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact31 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact32 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact33 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic8 _ _ fact32 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact34 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact25 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact35 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic12 _ _ _ _ _ fact4 fact10 fact8 fact30 (fun _ _ _ _ ↦ «conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact36 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic13 _ _ _ _ fact4 fact27 fact5 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact37 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact31 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact38 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic14 _ _ fact37 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact39 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic6 _ _ fact10 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact40 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact41 : T0Space (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic2 _ _ fact40 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic8 _ _ fact31 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact43 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicate (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact44 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact45 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact44 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact46 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact47 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact46 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact48 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic16 _ _ fact47 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact49 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact45 («conditional_rule.sum-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact50 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact51 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact52 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact53 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact54 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic18 _ _ _ fact53 fact46 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact55 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact54 («conditional_rule.sum-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact56 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact55 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact57 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact58 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact57 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact59 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact58 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact60 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h105 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h105
  have h106 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h105
    exact (inferInstance))
  let : Nonempty Bool := h106
  (by
    let I := Bool
    let h_nontrivial := h105
    let h_nonempty := h106
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact61 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact62 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact63 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact62 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact64 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact63 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact65 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact44 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact66 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact65 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact67 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact68 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact67 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact69 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact70 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact69 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact71 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic10 _ _ fact70 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact72 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact71 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact73 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact74 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact73 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact75 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact74 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact76 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact75 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact77 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact72 fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact78 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic20 _ _ _ fact68 fact77 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact79 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ fact78 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact80 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact81 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact80 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact82 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact83 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic22 _ _ _ fact81 fact82 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact84 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact83 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact85 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact84 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact86 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact87 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact88 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact89 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact90 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact88 fact89 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact91 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic20 _ _ _ fact86 fact90 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact92 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ fact91 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact93 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact57 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact94 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact95 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact94 («conditional_rule.sum-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact96 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact95 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact97 : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem fact98 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h172 : Countable ℕ := inferInstance
  let : Countable ℕ := h172
  (by
    let X := ℕ
    let h_countable := h172
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact99 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact98 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact100 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact101 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic23 _ _ _ fact100 fact74 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact102 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact103 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact99 fact102 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact104 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic20 _ _ _ fact97 fact103 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact105 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ fact104 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition106 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h184 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h184
  have h185 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h184
    exact (inferInstance))
  let : Nonempty Bool := h185
  have h183 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h184
    let h_nonempty := h185
    exact (inferInstance))
  exact h183
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition107 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h186 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition106
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h186
  have h182 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h182
theorem fact108 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h187 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition107
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact109 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact93 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact109 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact111 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic18 _ _ _ fact53 fact46 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact112 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic15 _ _ _ fact111 («conditional_rule.sum-scott» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic25 _ _ _ fact112 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact114 : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h202 : Finite Bool := inferInstance
  let : Finite Bool := h202
  have h203 : Countable Bool := (by
    let I := Bool
    let h_finite := h202
    exact (inferInstance))
  let : Countable Bool := h203
  (by
    let I := Bool
    let h_finite := h202
    let h_countable := h203
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem fact115 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact98 fact101 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact116 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic20 _ _ _ fact114 fact115 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact117 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ fact116 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact118 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact119 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition120 : Nonempty (CofiniteTopology ℕ) := by
  have h214 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h214
  have h213 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h214
    exact (inferInstance))
  exact h213
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition121 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h216 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h216
theorem fact122 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h215 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h217 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact119 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact123 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic27 _ _ _ fact122 («conditional_rule.sum-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact124 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact123 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact125 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact126 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h224 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h225 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic28 _ _ _ fact125 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact127 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic27 _ _ _ fact126 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact128 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact127 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact129 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact52 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact130 : T0Space (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact131 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact132 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact130 fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact133 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic20 _ _ _ fact129 fact132 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact134 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic21 _ _ fact133 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact135 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h240 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition107
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact136 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h243 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition107
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact137 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h248 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h249 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic29 _ _ _ _ _ fact118 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact138 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic27 _ _ _ fact137 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact139 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic17 _ _ fact138 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact140 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h254 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition107
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact141 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition142 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition143 : Nonempty TopologyByExample.NatUpperSpace := by
  have h263 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h263
theorem fact144 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h262 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h264 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact141 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact145 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact144 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact146 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic16 _ _ fact145 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact147 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact148 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact149 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h273 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h274 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact148 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact150 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact149 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact151 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact150 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact152 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact153 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h283 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h284 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact147 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact154 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact153 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact155 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact154 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact156 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact157 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact156 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact158 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact157 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact159 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact160 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact161 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact162 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact14 fact161 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact163 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact159 fact162 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact164 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact163 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact165 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact166 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact165 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact167 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact166 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact168 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact169 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact168 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact170 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact169 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact171 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact26 fact170 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact172 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact167 fact171 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact173 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact172 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact174 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact175 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact176 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact3 fact175 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact177 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact174 fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact178 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact177 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact179 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact180 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h323 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h324 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic28 _ _ _ fact179 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact181 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact180 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact182 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact181 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact183 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact184 : ¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact183 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact185 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact184 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact186 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h335 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic14 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact187 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact186 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact188 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact187 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition189 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h341 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition190 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h342 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  let : Nonempty TopologyByExample.PosetTwoZeros := h342
  have h340 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h340
theorem fact191 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h343 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition190
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact192 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact25 fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact193 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact166 fact192 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact194 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact193 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact195 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact196 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact195 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact197 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact196 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact198 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact199 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h360 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h361 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic29 _ _ _ _ _ fact198 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact200 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact199 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact201 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic25 _ _ _ fact200 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact202 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact203 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h370 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic14 _ _ fact202 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact204 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact205 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact204 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact206 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h377 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h378 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact37 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact207 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact206 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact208 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact207 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact209 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact210 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact209 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact211 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic30 _ _ _ fact210 fact165 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact212 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact213 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact214 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic30 _ _ _ fact213 fact168 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact215 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact212 fact214 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact216 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact211 fact215 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact217 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact218 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact40 fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact219 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact210 fact218 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact220 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact219 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact221 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h403 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition190
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact222 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h406 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition190
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact223 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h411 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h412 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic29 _ _ _ _ _ fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact224 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact223 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact225 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact224 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact226 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h417 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition190
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact227 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h424 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h425 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h424
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h425
  (by
    let X := ℝ
    let h_continuum := h424
    let h_uncountable := h425
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact228 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition229 : Nonempty (CofiniteTopology ℝ) := by
  have h428 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h429 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h428
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h429
  have h430 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h428
    let h_uncountable := h429
    exact (inferInstance))
  let : Infinite ℝ := h430
  have h427 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h428
    let h_uncountable := h429
    let h_infinite := h430
    exact (inferInstance))
  exact h427
theorem fact230 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h431 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h432 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact228 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact231 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact230 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact232 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic16 _ _ fact231 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact233 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact234 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact235 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact236 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact237 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic31 _ _ _ fact234 fact236 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact238 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact237 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact239 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h448 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h449 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact238 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact240 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact241 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact240 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact242 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact243 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h458 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h459 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact237 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact244 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact243 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact245 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact244 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact246 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact247 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact246 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact248 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact247 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact249 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact250 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact251 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact250 fact161 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact252 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact249 fact251 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact253 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact252 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact254 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact255 : ¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact254 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact256 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact255 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact257 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact258 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact259 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact260 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact259 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact261 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic10 _ _ fact260 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact262 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact261 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact263 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact262 fact170 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact264 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact258 fact263 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact265 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact264 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact266 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h497 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h498 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h497
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h498
  (by
    let X := ℝ
    let h_continuum := h497
    let h_uncountable := h498
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact267 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h500 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h501 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h500
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h501
  have h502 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h500
    let h_uncountable := h501
    exact (inferInstance))
  let : Infinite ℝ := h502
  (by
    let X := ℝ
    let h_continuum := h500
    let h_uncountable := h501
    let h_infinite := h502
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact268 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic32 _ _ _ _ fact233 fact266 fact267 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact269 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h504 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h505 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact268 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact270 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact269 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact271 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact270 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact272 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h512 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h513 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic28 _ _ _ fact179 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact273 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact272 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact274 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact273 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact275 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact276 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact275 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact277 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h524 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h525 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact276 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact278 : ¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact277 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact279 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact278 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact280 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h532 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic14 _ _ fact227 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact281 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact280 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact282 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact281 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition283 : Nonempty TopologyByExample.Telophase := by
  have h538 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition284 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := by
  have h539 : Nonempty TopologyByExample.Telophase := condition283
  let : Nonempty TopologyByExample.Telophase := h539
  have h537 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h537
theorem fact285 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h540 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition284
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact286 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact287 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact286 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact289 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact289 fact228 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact291 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h555 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h556 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic29 _ _ _ _ _ fact290 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact292 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact291 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact293 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic25 _ _ _ fact292 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact294 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h563 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic14 _ _ fact275 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact295 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact294 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact296 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact295 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact297 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h570 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h571 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact236 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact298 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact297 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact299 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact298 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact300 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact301 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact302 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact289 fact214 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact303 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact301 fact302 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact304 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact303 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact305 : T0Space TopologyByExample.Telophase :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact306 : T0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact233 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact307 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact306 fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact308 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact305 fact307 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact309 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact308 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact310 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h594 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition284
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact311 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h597 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition284
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact312 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h602 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h603 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic29 _ _ _ _ _ fact235 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact313 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact312 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact313 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact315 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h608 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition284
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact316 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact317 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact316 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact318 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h614 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h615 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h614
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h614
    let h_countable_bounded := h615
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact319 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact317 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact320 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact321 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h619 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h619
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact322 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact317 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact323 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact324 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact323 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact325 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact326 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact325 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact327 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ _ fact324 fact326 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact328 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact327 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact329 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact316 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact330 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact329 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact331 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact332 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h638 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h638
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h638
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact333 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic34 _ _ _ _ fact331 fact316 fact332 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact334 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact335 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h642 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h642
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact336 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic35 _ _ _ fact331 fact335 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact337 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact332 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic11 _ _ _ fact331 fact334 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact339 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact340 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact341 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact338 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact342 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic30 _ _ _ fact331 fact316 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact343 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact334 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact344 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact343 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact345 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact346 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact347 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact346 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact348 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h664 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h664
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact349 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact347 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact350 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact351 : TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact352 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h670 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h670
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact353 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact350 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact354 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact346 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact355 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact354 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact356 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h679 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h679
  have h680 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h679
    let h_countable_bounded := h680
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact357 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact358 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact359 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact360 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic36 _ _ _ _ fact358 fact359 fact357 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact361 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact362 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact363 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact362 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact364 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact346 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact358 fact361 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact366 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact367 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact356 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact368 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact365 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact369 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic30 _ _ _ fact358 fact346 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact370 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact361 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact371 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact372 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact360 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact373 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact374 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact375 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact374 («conditional_rule.cofinite-point-locally-compact» (X := (ℚ)))
theorem fact376 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact377 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact374 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact378 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact377 («conditional_rule.cofinite-point-compact-open-basis» (X := (ℚ)))
theorem fact379 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact380 : Countable ℚ := inferInstance
theorem fact381 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact382 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic6 _ _ fact381 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact383 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic1 _ _ fact374 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact384 : ¬(BaireSpace ℚ) :=
  propLogic37 _ _ _ _ fact380 fact382 fact383 (fun _ _ _ ↦ «conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := (ℚ)))
theorem fact385 : ¬(BaireSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact384 («conditional_rule.cofinite-point-baire» (X := (ℚ)))
theorem fact386 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact375 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact387 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact388 : T2Space ℚ :=
  propLogic10 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact389 : TopologyByExample.KCSpace ℚ :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact390 : T1Space ℚ :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact391 : FirstCountableTopology ℚ :=
  propLogic6 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact392 : FrechetUrysohnSpace ℚ :=
  propLogic10 _ _ fact391 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact393 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact394 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic38 _ _ _ fact392 fact393 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact395 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic35 _ _ _ fact390 fact394 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
theorem fact396 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic39 _ _ _ fact389 fact395 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (ℚ)))
theorem fact397 : CompactSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (ℚ)))
theorem fact398 : TopologyByExample.SoberSpace ℚ :=
  propLogic6 _ _ fact388 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact399 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic40 _ _ _ fact398 fact374 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact400 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact399 («conditional_rule.cofinite-point-core-compact» (X := (ℚ)))
theorem fact401 : Countable (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic2 _ _ fact380 («conditional_rule.cofinite-point-countable» (X := (ℚ)))
theorem fact402 : T1Space (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic2 _ _ fact390 («conditional_rule.cofinite-point-t1» (X := (ℚ)))
theorem fact403 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact404 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact405 : ¬(Finite ℚ) :=
  propLogic3 _ _ fact404 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact406 : ¬(Finite (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact405 («conditional_rule.cofinite-point-finite» (X := (ℚ)))
theorem fact407 : FirstCountableTopology (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic41 _ _ _ _ fact380 fact391 («conditional_rule.cofinite-point-first-countable» (X := (ℚ)))
theorem fact408 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic42 _ _ fact393 («conditional_rule.cofinite-point-kc» (X := (ℚ)))
theorem fact409 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact373 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact410 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic3 _ _ fact409 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact411 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic8 _ _ fact410 («conditional_rule.cofinite-point-noetherian» (X := (ℚ)))
theorem fact412 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic43 _ _ _ _ fact401 fact407 fact375 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact413 : SecondCountableTopology (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic44 _ _ _ fact401 fact407 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact414 : TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic2 _ _ fact398 («conditional_rule.cofinite-point-sober» (X := (ℚ)))
theorem fact415 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact416 : T0Space ℚ :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact417 : T0Space (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic2 _ _ fact416 («conditional_rule.cofinite-point-t0» (X := (ℚ)))
theorem fact418 : ¬(T2Space (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic42 _ _ fact393 («conditional_rule.cofinite-point-t2» (X := (ℚ)))
theorem fact419 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic3 _ _ fact418 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact420 : TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic10 _ _ fact414 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact421 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic45 _ _ _ fact417 fact419 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact422 : Countable TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact423 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact424 : TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact423 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact425 : T1Space TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact426 : TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact427 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
theorem fact428 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic46 _ _ _ _ _ fact422 fact424 fact426 fact427 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact429 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic16 _ _ fact428 («conditional_rule.cofinite-point-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact430 : CompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact431 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic17 _ _ fact427 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact432 : TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic21 _ _ fact424 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact433 : Countable (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic21 _ _ fact422 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact434 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_compactSpace
theorem fact435 : ¬(Finite TopologyByExample.CofiniteLeftRayRat) :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact436 : ¬(Finite (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic17 _ _ fact435 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact437 : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact438 : FirstCountableTopology TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact437 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact439 : FirstCountableTopology (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic47 _ _ _ _ fact422 fact438 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact440 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic38 _ _ _ fact423 fact427 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact441 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact440 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact442 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic42 _ _ fact441 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact443 : LocallyCompactSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic21 _ _ fact423 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact444 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic48 _ _ _ _ fact422 fact423 fact427 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact445 : ¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact444 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact446 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic17 _ _ fact445 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact447 : T0Space TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact425 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact448 : T0Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic21 _ _ fact447 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact449 : T1Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat) :=
  propLogic21 _ _ fact425 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact450 : ¬(T2Space (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic42 _ _ fact441 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact451 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic49 _ _ _ _ fact448 fact439 fact446 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.CofinitePoint TopologyByExample.CofiniteLeftRayRat)))
theorem fact452 : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
theorem fact453 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact454 : CompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic21 _ _ fact453 («conditional_rule.countable-power-compact» (X := (CofiniteTopology ℕ)))
theorem fact455 : Countable (CofiniteTopology ℕ) :=
  have h848 : Countable ℕ := inferInstance
  let : Countable ℕ := h848
  (by
    let X := ℕ
    let h_countable := h848
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact456 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h851 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h851
  (by
    let X := ℕ
    let h_infinite := h851
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact457 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact458 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h852 : Nonempty (CofiniteTopology ℕ) := condition120
  propLogic50 _ _ _ _ _ _ fact453 fact98 fact87 fact456 fact457 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact459 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ _ fact455 fact458 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact460 : ¬(CompletelyRegularSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact459 («conditional_rule.countable-power-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact461 : TopologyByExample.CoreCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic51 _ _ _ fact72 fact453 («conditional_rule.countable-power-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact462 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h862 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h862
  (by
    let X := ℕ
    let h_infinite := h862
    exact (inferInstance))
theorem fact463 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact457 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact464 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact462 fact463 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact465 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → CofiniteTopology ℕ)) :=
  propLogic52 _ _ _ fact464 («conditional_rule.countable-power-not-cds-of-not-td» (X := (CofiniteTopology ℕ)))
theorem fact466 : ¬(Countable (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact465 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact467 : ¬(TopologyByExample.BiconnectedSpace (CofiniteTopology ℕ)) :=
  have h871 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h871
  (by
    let X := ℕ
    let h_infinite := h871
    exact (TopologyByExample.CofiniteTopology.not_biconnected))
theorem fact468 : ¬(Subsingleton (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact467 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (CofiniteTopology ℕ)))
theorem fact469 : ¬(DiscreteTopology (ℕ → CofiniteTopology ℕ)) :=
  propLogic53 _ _ fact468 («conditional_rule.countable-power-discrete» (X := (CofiniteTopology ℕ)))
theorem fact470 : T0Space (ℕ → CofiniteTopology ℕ) :=
  propLogic21 _ _ fact130 («conditional_rule.countable-power-t0» (X := (CofiniteTopology ℕ)))
theorem fact471 : ¬(TopologyByExample.ScatteredSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic53 _ _ fact468 («conditional_rule.countable-power-scattered» (X := (CofiniteTopology ℕ)))
theorem fact472 : ¬(Finite (ℕ → CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact470 fact471 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact473 : FirstCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic21 _ _ fact99 («conditional_rule.countable-power-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact474 : ¬(TopologyByExample.KCSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact452 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact475 : LocallyCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic51 _ _ _ fact71 fact453 («conditional_rule.countable-power-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact476 : ¬(TopologyByExample.SoberSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact119 («conditional_rule.countable-power-sober» (X := (CofiniteTopology ℕ)))
theorem fact477 : T1Space (ℕ → CofiniteTopology ℕ) :=
  propLogic21 _ _ fact87 («conditional_rule.countable-power-t1» (X := (CofiniteTopology ℕ)))
theorem fact478 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h892 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h892
  (by
    let X := ℕ
    let h_infinite := h892
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact479 : ¬(T2Space (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact478 («conditional_rule.countable-power-t2» (X := (CofiniteTopology ℕ)))
theorem fact480 : ¬(TopologyByExample.WellFilteredSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic17 _ _ fact118 («conditional_rule.countable-power-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact481 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact482 : LocallyConnectedSpace ℕ :=
  propLogic10 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact483 : ZeroDimensionalSpace ℕ :=
  propLogic10 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact484 : AlexandrovDiscrete ℕ :=
  propLogic19 _ _ _ fact482 fact483 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact485 : TopologyByExample.BSpace ℕ :=
  propLogic10 _ _ fact484 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact486 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic6 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact487 : BaireSpace ℕ :=
  propLogic6 _ _ fact486 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact488 : TopologyByExample.CSpace ℕ :=
  propLogic10 _ _ fact485 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact489 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic10 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact490 : T2Space ℕ :=
  propLogic10 _ _ fact489 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact491 : TopologyByExample.KCSpace ℕ :=
  propLogic6 _ _ fact490 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact492 : TopologyByExample.CoherentSpace ℕ :=
  propLogic6 _ _ fact491 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact493 : ¬(Finite ℕ) :=
  have h921 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h921
  (by
    let X := ℕ
    let h_infinite := h921
    exact (Infinite.not_finite))
theorem fact494 : ¬(CompactSpace ℕ) :=
  propLogic4 _ _ _ fact481 fact493 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact495 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact496 : LocallyCompactSpace ℕ :=
  propLogic30 _ _ _ fact482 fact495 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact497 : PrespectralSpace ℕ :=
  propLogic54 _ _ _ fact483 fact496 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact498 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic6 _ _ fact496 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact499 : Countable ℕ :=
  have h930 : Countable ℕ := inferInstance
  let : Countable ℕ := h930
  (by
    let X := ℕ
    let h_countable := h930
    exact (inferInstance))
theorem fact500 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic10 _ _ fact499 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact501 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact500 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact502 : T1Space ℕ :=
  propLogic6 _ _ fact490 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact503 : TopologyByExample.DSpace ℕ :=
  propLogic6 _ _ fact502 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact504 : SecondCountableTopology ℕ :=
  propLogic10 _ _ fact495 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact505 : FirstCountableTopology ℕ :=
  propLogic6 _ _ fact504 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact506 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic3 _ _ fact494 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact507 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic10 _ _ fact481 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact508 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic44 _ _ _ fact488 fact503 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact509 : TopologyByExample.SoberSpace ℕ :=
  propLogic6 _ _ fact490 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact510 : T0Space ℕ :=
  propLogic10 _ _ fact507 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact511 : TopologyByExample.TDSpace ℕ :=
  propLogic30 _ _ _ fact510 fact484 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact512 : TopologyByExample.WellFilteredSpace ℕ :=
  propLogic10 _ _ fact491 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℕ)))
theorem fact513 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact514 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact515 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact516 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact517 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact518 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact519 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact520 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact519 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact521 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic55 _ _ _ _ _ fact515 fact516 fact518 fact520 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact522 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic14 _ _ fact521 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact523 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact516 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact524 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact525 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact524 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact526 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact517 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact527 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact526 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact528 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic56 _ _ _ fact517 fact515 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact529 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic8 _ _ fact520 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact530 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic44 _ _ _ fact525 fact528 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact531 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic45 _ _ _ fact516 fact520 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact532 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic14 _ _ fact531 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact533 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact526 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact534 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact517 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact535 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact534 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact536 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic45 _ _ _ fact516 fact520 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact537 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic8 _ _ fact536 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact538 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact539 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic0 _ _ _ fact538 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact540 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact539 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact541 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact542 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact543 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact544 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact543 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact545 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact544 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact546 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact547 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact542 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact548 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic1 _ _ fact547 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact549 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact550 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic14 _ _ fact549 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact551 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact552 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact551 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact553 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact554 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact555 : LocallyConnectedSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic10 _ _ fact554 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact556 : ¬(AlexandrovDiscrete TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact538 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact557 : ¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic11 _ _ _ fact555 fact556 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact558 : ¬(CompletelyRegularSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ _ fact553 fact557 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact559 : ¬(CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact558 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact560 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact561 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact560 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact562 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact553 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact563 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact564 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact563 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact565 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact566 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact541 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact567 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact566 («conditional_rule.alexandroff-duplicate-discrete» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact568 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact538 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact569 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact568 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact570 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact569 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact571 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact572 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact571 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact573 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact552 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact574 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic57 _ _ _ _ fact562 fact561 fact547 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact575 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact539 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact576 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic45 _ _ _ fact560 fact542 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact577 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic14 _ _ fact576 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact578 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact579 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic6 _ _ fact563 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact580 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact579 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact581 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact571 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact582 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact581 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact583 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic45 _ _ _ fact560 fact542 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact584 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact583 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact585 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic3 _ _ fact559 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact586 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
theorem fact587 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
theorem fact588 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
theorem fact589 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic58 _ _ _ _ fact586 fact587 fact588 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact590 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
theorem fact591 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact592 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact591 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact593 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
theorem fact594 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
theorem fact595 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact596 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
theorem fact597 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
theorem fact598 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact599 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic6 _ _ fact587 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact600 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact601 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
theorem fact602 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic45 _ _ _ fact596 fact590 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact603 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
theorem fact604 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic11 _ _ _ fact586 fact597 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact605 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact606 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact607 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact608 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact605 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact609 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ _ fact607 fact608 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact610 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact611 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact612 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact613 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact614 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact615 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact614 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact616 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact615 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact617 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact618 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact619 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact620 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact619 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact621 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact622 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact623 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact619 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact624 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact625 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact626 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact624 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact627 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact626 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact628 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic3 _ _ fact627 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact629 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic45 _ _ _ fact625 fact628 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact630 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact631 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact630 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact632 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic1 _ _ fact631 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact633 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact634 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact635 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic11 _ _ _ fact633 fact634 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact636 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact635 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact637 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact638 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact637 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact639 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
theorem fact640 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact641 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic6 _ _ fact640 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact642 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact643 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact644 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact643 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact645 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact636 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact646 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact634 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact647 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
theorem fact648 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact649 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic40 _ _ _ fact648 fact636 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact650 : T1Space TopologyByExample.KTopology :=
  propLogic6 _ _ fact633 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact651 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact652 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic31 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact653 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic6 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact654 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1159 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1158 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic59 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact647 fact630 h1159
  exact h1158
theorem fact655 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic35 _ _ _ fact650 fact654 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact656 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact657 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic6 _ _ fact656 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact658 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact659 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic6 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact660 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic18 _ _ _ fact659 fact632 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact661 : T0Space TopologyByExample.KTopology :=
  propLogic6 _ _ fact650 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact662 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic10 _ _ fact640 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
theorem fact663 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic3 _ _ fact646 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
theorem fact664 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact665 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1178 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1177 : T2Space TopologyByExample.OpenLongRay := propLogic10 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact664 h1178
    exact h1177
theorem fact666 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact665 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact667 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact668 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic19 _ _ _ fact665 fact667 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact669 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic19 _ _ _ fact668 fact667 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact670 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact669 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact671 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic60 _ _ _ _ fact666 fact670 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact672 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact665 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact673 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact672 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact674 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact673 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact675 : T0Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact672 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact676 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic2 _ _ fact675 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact677 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact678 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact677 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact679 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact680 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact681 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact682 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact683 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact677 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact684 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact683 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact685 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact686 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact687 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact688 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact677 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact689 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact690 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact691 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact679 fact686 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact692 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact685 fact688 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact693 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact679 fact686 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact694 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact695 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic30 _ _ _ fact694 fact677 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact696 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact697 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic3 _ _ fact696 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact698 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic3 _ _ fact697 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact699 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact693 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact700 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic45 _ _ _ fact694 fact698 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact701 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact702 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact701 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact703 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact704 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact703 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact705 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact704 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact706 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact707 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic44 _ _ _ fact704 fact706 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact708 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact707 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact709 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic19 _ _ _ fact705 fact708 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact710 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact711 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact710 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact712 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact710 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact713 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact703 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact714 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact705 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact715 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact716 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact717 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic36 _ _ _ _ fact716 fact710 fact715 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact718 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact715 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact719 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic18 _ _ _ fact710 fact718 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact720 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic44 _ _ _ fact704 fact706 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact721 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact701 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact722 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact723 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact722 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact724 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact723 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact725 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic3 _ _ fact717 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact726 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact141 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact727 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact148 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact728 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact15 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact729 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact147 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact730 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact731 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact730 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact732 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact11 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact733 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact26 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact734 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact3 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact735 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact9 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact736 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact735 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact737 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact29 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact738 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact0 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact739 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1292 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact740 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact25 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact741 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact198 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact742 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact202 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact743 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact37 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact744 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact212 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact745 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic21 _ _ fact40 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact746 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1307 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact747 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1310 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact748 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic17 _ _ fact31 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact749 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1315 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact750 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact589 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact751 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact592 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact752 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact591 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact753 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic21 _ _ fact593 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact754 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact755 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact595 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact756 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic21 _ _ fact596 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact757 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact588 («conditional_rule.open-extension-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact758 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact597 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact759 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact598 («conditional_rule.open-extension-finite» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact760 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic21 _ _ fact599 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact761 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact590 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact600 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact763 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact601 («conditional_rule.open-extension-scott» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact764 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic21 _ _ fact587 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact765 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact602 («conditional_rule.open-extension-sober» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact766 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact603 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact767 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace)) :=
  propLogic21 _ _ fact586 («conditional_rule.open-extension-t0» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact768 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.HofmannLawsonSpace))) :=
  propLogic17 _ _ fact604 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact769 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact770 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact258 fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact771 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic21 _ _ fact770 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact772 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact773 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact772 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact774 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact775 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic22 _ _ _ fact773 fact774 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact776 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1367 : Nonempty TopologyByExample.Telophase := condition283
  have _h1368 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic61 _ _ _ fact775 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact777 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic17 _ _ fact776 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact778 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact779 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact778 fact735 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact780 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic21 _ _ fact779 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact781 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact301 fact212 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact782 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic21 _ _ fact781 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact783 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact305 fact40 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact784 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic21 _ _ fact783 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition785 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := by
  have h1387 : Nonempty TopologyByExample.Telophase := condition283
  let : Nonempty TopologyByExample.Telophase := h1387
  have h1388 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h1388
  have h1386 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := inferInstance
  exact h1386
theorem fact786 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h1389 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition785
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition787 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1397 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1397
  have h1398 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1397
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1398
  have h1396 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1397
    let h_infinite := h1398
    exact (inferInstance))
  exact h1396
theorem fact788 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1395 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h1399 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic62 _ _ _ _ _ fact156 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact789 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic27 _ _ _ fact788 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact790 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic63 _ _ _ fact789 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact791 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic17 _ _ fact790 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact792 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact793 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact794 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic61 _ _ _ fact793 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact795 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic17 _ _ fact794 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact796 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact797 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact796 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact798 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact799 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact798 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact800 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact165 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact801 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact802 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact803 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact802 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact804 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact800 fact803 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact805 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact799 fact804 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact806 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic64 _ _ _ fact797 fact805 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact807 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic21 _ _ fact806 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact808 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact809 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact810 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact165 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact811 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact810 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact812 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact813 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic44 _ _ _ fact811 fact812 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact814 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact815 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact816 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact814 fact815 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact817 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact816 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact818 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact817 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact819 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact802 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact820 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact819 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact821 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact820 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact822 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic44 _ _ _ fact818 fact821 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact823 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact824 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact823 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact825 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact824 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact826 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact827 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact825 fact826 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact828 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact827 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact829 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic65 _ _ _ _ _ fact813 fact822 fact828 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact830 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact809 fact829 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact831 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic64 _ _ _ fact808 fact830 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact832 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic21 _ _ fact831 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact833 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact834 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1479 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1479
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1479
    exact (not_countable))
theorem fact835 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic38 _ _ _ fact833 fact834 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact836 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1481 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  propLogic14 _ _ fact835 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact837 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic27 _ _ _ fact836 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact838 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic63 _ _ _ fact837 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact839 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic17 _ _ fact838 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact840 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact841 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic11 _ _ _ fact840 fact793 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact842 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact841 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact843 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic61 _ _ _ fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact844 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic17 _ _ fact843 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact845 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact846 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact833 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact847 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact210 fact846 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact848 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic20 _ _ _ fact845 fact847 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact849 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic64 _ _ _ fact840 fact848 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact850 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic21 _ _ fact849 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact851 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic61 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact852 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic17 _ _ fact851 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact853 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact209 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact854 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact810 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact855 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact856 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact857 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact858 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact856 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact859 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact860 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact855 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact861 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic44 _ _ _ fact174 fact800 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact862 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic66 _ _ _ fact209 fact210 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact863 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ _ fact174 fact859 fact860 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact864 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact857 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact865 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact862 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact866 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic33 _ _ _ fact858 fact860 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1532 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1532
theorem fact868 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1531 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1533 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic67 _ _ _ _ _ _ _ fact15 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact869 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact870 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1536 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1537 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic68 _ _ _ _ _ fact869 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact871 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact872 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact11 fact871 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact873 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact871 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact874 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact873 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact875 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact26 fact874 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact876 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact877 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact876 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact878 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact735 fact877 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact879 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1552 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic14 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact880 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1555 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1556 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic69 _ _ _ fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact881 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact25 fact873 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact882 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1561 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1562 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic26 _ _ _ fact37 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact883 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact876 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact884 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact212 fact883 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact885 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact876 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact886 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact40 fact885 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact887 : T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact9 fact876 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact888 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1575 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1576 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic26 _ _ _ fact17 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact889 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1579 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1580 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic29 _ _ _ _ _ fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact890 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact891 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic45 _ _ _ fact40 fact890 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact892 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1587 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1588 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic26 _ _ _ fact891 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact893 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1591 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1592 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact141 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact894 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1595 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1596 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact148 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact895 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1599 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1600 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic67 _ _ _ _ _ _ _ fact15 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact896 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1603 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1604 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact147 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact897 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact898 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact13 fact897 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact899 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ fact898 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact900 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact897 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact901 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact14 fact900 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact902 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact73 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact903 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact11 fact902 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact904 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact26 fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact905 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact3 fact100 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact906 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact735 fact89 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact907 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1625 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1626 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact29 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact908 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1629 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic14 _ _ fact0 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact909 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1632 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1633 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic69 _ _ _ fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact910 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact25 fact75 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact911 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1638 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1639 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic29 _ _ _ _ _ fact198 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact912 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1642 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic14 _ _ fact202 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact913 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1645 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1646 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact37 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact914 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1649 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1650 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic28 _ _ _ fact125 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact915 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact40 fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact916 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact917 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1657 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1658 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic28 _ _ _ fact916 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact918 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1661 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1662 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact17 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact919 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1665 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1666 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic29 _ _ _ _ _ fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact920 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1669 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  have _h1670 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact891 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact921 : TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact317 fact678 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition922 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h1676 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1677 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1676
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1677
  have h1675 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1676
    let h_nonempty := h1677
    exact (inferInstance))
  exact h1675
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition923 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1679
theorem fact924 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1678 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1680 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic70 _ _ _ _ _ _ _ fact318 fact683 fact699 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact925 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact319 fact679 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact926 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1685 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1686 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic68 _ _ _ _ _ fact680 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact927 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact321 fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact928 : PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact322 fact682 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact929 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact330 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact930 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact333 fact685 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact931 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1697 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1698 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact334 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact932 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact337 fact688 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact933 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1703 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1704 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic69 _ _ _ fact339 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact934 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact329 fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact935 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1709 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1710 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact340 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact936 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact332 fact692 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact937 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1715 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1716 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact341 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact938 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact342 fact695 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact939 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact331 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact940 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1723 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact343 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact941 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1727 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact344 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact942 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1731 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1732 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact338 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact943 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1735 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition922
  have _h1736 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact345 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact944 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic40 _ _ _ fact131 fact125 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition945 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1742 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1743 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1742
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1743
  have h1741 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1742
    let h_nonempty := h1743
    exact (inferInstance))
  exact h1741
theorem fact946 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1744 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1745 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic28 _ _ _ fact944 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact947 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact347 fact73 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact948 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic44 _ _ _ fact74 fact89 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact949 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact948 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact950 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1754 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1755 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic70 _ _ _ _ _ _ _ fact348 fact75 fact949 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact951 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact349 fact74 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact952 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact350 fact897 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact953 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ fact952 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact954 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact352 fact900 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact955 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact353 fact902 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact956 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact355 fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact957 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1770 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1771 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact357 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact958 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1774 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1775 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact361 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact959 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1778 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1779 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact363 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact960 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact364 fact102 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact961 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1784 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1785 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic69 _ _ _ fact366 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact962 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact354 fact75 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact963 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1790 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1791 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic29 _ _ _ _ _ fact362 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact964 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1794 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic14 _ _ fact367 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact965 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1797 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1798 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact368 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact966 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1801 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1802 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic28 _ _ _ fact125 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact967 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic19 _ _ _ fact358 fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact968 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1807 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1808 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact370 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact969 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1811 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1812 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact371 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact970 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1815 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1816 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic29 _ _ _ _ _ fact365 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact971 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1819 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1820 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic26 _ _ _ fact372 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact972 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1823 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1824 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic70 _ _ _ _ _ _ _ fact348 fact683 fact699 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact973 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact349 fact679 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact974 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1829 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1830 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic68 _ _ _ _ _ fact680 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact975 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact352 fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact976 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact355 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact977 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1837 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1838 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact357 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact978 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1841 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1842 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact361 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact979 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1845 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact363 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact980 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact364 fact688 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact981 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1851 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1852 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic69 _ _ _ fact366 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact982 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact354 fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact983 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1857 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1858 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic28 _ _ _ fact690 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact984 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1861 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1862 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact362 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact985 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1865 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic14 _ _ fact367 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact986 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1868 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact368 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact987 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact358 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact988 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1874 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1875 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact370 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact989 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1878 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1879 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact371 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact990 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1882 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1883 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact365 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact991 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1886 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition945
  have _h1887 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact372 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact992 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact993 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact992 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact994 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic35 _ _ _ fact876 fact993 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact995 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1894 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1895 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact994 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact996 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact997 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact998 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1900 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact997 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact999 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic71 _ _ _ _ fact455 fact87 fact456 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact1000 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1907 : Nonempty (CofiniteTopology ℕ) := condition120
  propLogic1 _ _ fact999 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact1001 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1909 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1910 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic67 _ _ _ _ _ _ _ fact1000 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1002 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1913 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1914 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact996 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1003 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1917 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1918 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic68 _ _ _ _ _ fact869 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1004 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1005 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact453 fact1004 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1006 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact70 fact871 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1007 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact72 fact874 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1008 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact1009 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1927 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1928 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact1008 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1010 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact88 fact877 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1011 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact1008 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1012 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1935 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1936 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact1011 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1013 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1014 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact1013 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1015 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact99 fact1014 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1016 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact869 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1017 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1945 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic72 _ _ _ fact1016 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1018 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact71 fact873 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1019 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact1020 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1951 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1952 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact1019 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1021 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact1022 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1955 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic73 _ _ _ _ _ fact1021 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1023 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact98 fact1013 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1024 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1961 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1962 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic26 _ _ _ fact119 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1025 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact87 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact1026 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact1025 fact883 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1027 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact130 fact885 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1028 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic19 _ _ _ fact87 fact876 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1029 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact1016 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1030 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1975 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1976 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact1029 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1031 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1979 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1980 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic29 _ _ _ _ _ fact118 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1032 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1983 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1984 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition867
  propLogic28 _ _ _ fact992 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1033 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1990 : Countable ℕ := inferInstance
  let : Countable ℕ := h1990
  have h1991 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1991
  (by
    let X := ℕ
    let h_countable := h1990
    let h_infinite := h1991
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1034 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic22 _ _ _ fact462 fact1033 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1035 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1034 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1036 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1994 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h1995 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1035 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1037 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic31 _ _ _ fact88 fact119 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1038 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1037 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact1039 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2002 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2003 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1038 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1040 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2006 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2007 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic67 _ _ _ _ _ _ _ fact1000 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1041 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2010 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2011 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1037 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1042 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2014 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2015 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic68 _ _ _ _ _ fact680 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1043 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact453 fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1044 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact72 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1045 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact455 fact685 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1046 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact88 fact686 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1047 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact1048 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact1047 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact1049 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact1050 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2030 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1049 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1051 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact99 fact688 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1052 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1053 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2038 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2039 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic69 _ _ _ fact1052 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1054 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact71 fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2044 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2045 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic28 _ _ _ fact690 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1056 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic74 _ _ _ _ fact70 fact88 fact119 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2050 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2051 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact1056 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1058 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact98 fact692 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1059 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2056 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2057 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact119 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1060 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1025 fact695 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1061 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact130 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1062 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2064 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2065 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic28 _ _ _ fact696 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1063 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2068 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2069 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact478 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2072 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2073 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact118 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1065 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2076 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2077 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact458 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1066 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2081 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2081
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1067 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact453 fact1066 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1068 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1069 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1068 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1070 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1069 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1071 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact72 fact1070 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1072 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1073 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact455 fact1072 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1074 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1075 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1074 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1076 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic75 _ _ _ _ fact1072 fact1068 fact1075 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1077 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2098 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2099 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2098
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2099
  have h2097 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2098
    let h_nonempty := h2099
    exact (inferInstance))
  exact h2097
theorem fact1078 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2096 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2100 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1077
  propLogic28 _ _ _ fact1076 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1079 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2105 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2105
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1080 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1079 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1081 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact99 fact1080 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1082 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact98 fact1079 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1083 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1075 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1084 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ fact1068 fact1083 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1085 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2115 : Nonempty (CofiniteTopology ℕ) := condition120
  have _h2116 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1077
  propLogic28 _ _ _ fact1084 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1086 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1087 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact130 fact1086 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1088 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact1089 : ¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2122 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2123 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic76 _ _ _ _ _ _ _ fact1088 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1090 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact259 fact160 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1091 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ fact1090 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1092 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1093 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact260 fact1092 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1094 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact235 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact1095 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2136 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2137 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic69 _ _ _ fact1094 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1096 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact261 fact169 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1097 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1098 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2142 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2143 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic28 _ _ _ fact1097 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1099 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h2147 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h2148 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h2147
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h2148
  have h2149 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h2147
    let h_uncountable := h2148
    exact (inferInstance))
  let : Infinite ℝ := h2149
  (by
    let X := ℝ
    let h_continuum := h2147
    let h_uncountable := h2148
    let h_infinite := h2149
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1100 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2150 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2151 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact1099 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1101 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact1099 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact1102 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic45 _ _ _ fact306 fact1101 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact1103 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2158 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2159 : Nonempty TopologyByExample.NatUpperSpace := condition143
  propLogic26 _ _ _ fact1102 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1104 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact1105 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2162 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2163 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic70 _ _ _ _ _ _ _ fact1104 fact683 fact699 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1106 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2166 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2167 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic68 _ _ _ _ _ fact680 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1107 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact250 fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1108 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact260 fact682 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1109 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact262 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1110 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2176 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2177 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact268 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1111 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact234 fact686 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1112 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2182 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic14 _ _ fact227 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1113 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2185 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2186 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic69 _ _ _ fact1094 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1114 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact261 fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1115 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2191 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2192 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact236 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1116 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact289 fact695 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1117 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact306 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1118 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2199 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2200 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic28 _ _ _ fact696 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1119 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2203 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2204 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1099 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1120 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2207 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic29 _ _ _ _ _ fact235 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1121 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2211 : Nonempty (CofiniteTopology ℝ) := condition229
  have _h2212 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1102 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1122 : AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact165 fact816 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1123 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact810 fact817 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1124 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact819 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact1125 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1124 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact1126 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h2223 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2224 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic70 _ _ _ _ _ _ _ fact853 fact827 fact1125 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1127 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact811 fact818 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1128 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2231 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2231
  have h2232 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2231
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2232
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2231
    let h_infinite := h2232
    exact (Infinite.not_finite))
theorem fact1129 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ _ fact801 fact1128 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1130 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2234 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2235 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic28 _ _ _ fact1129 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1131 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact817 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact1132 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact854 fact1131 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1133 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact167 fact828 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1134 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2244 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2245 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic28 _ _ _ fact834 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1135 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact812 fact821 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1136 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2250 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2251 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic28 _ _ _ fact1128 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1137 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2254 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2255 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic69 _ _ _ fact857 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1138 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact166 fact827 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact1129 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2262 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2263 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic28 _ _ _ fact1139 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1141 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact819 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact1142 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact862 fact1141 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1143 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic30 _ _ _ fact846 fact816 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact1144 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact211 fact1143 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1145 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2274 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2275 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic26 _ _ _ fact863 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1146 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2278 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2279 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic26 _ _ _ fact864 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1147 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact865 fact1125 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1148 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2284 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2285 : Nonempty (WithDiscreteTopology ℝ) := condition787
  propLogic26 _ _ _ fact866 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1149 : CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1067 fact681 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1150 : TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1071 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1151 : Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1073 fact685 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1152 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2295 : Nonempty (CofiniteTopology ℕ) := condition120
  let : Nonempty (CofiniteTopology ℕ) := h2295
  have h2296 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1077
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2296
  have h2294 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2294
theorem fact1153 : ¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2297 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1152
  have _h2298 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1078 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1154 : FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1081 fact688 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1155 : SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1082 fact692 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1156 : ¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2305 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1152
  have _h2306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1085 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1157 : T0Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1087 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1158 : ¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2311 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1152
  have _h2312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic28 _ _ _ fact696 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1159 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2315 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2315
theorem fact1160 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2316 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact141 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1161 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2320 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2321 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact148 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1162 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2324 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2325 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic77 _ _ _ _ _ _ _ fact15 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1163 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2328 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2329 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact147 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1164 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact1165 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2332 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic78 _ _ _ _ _ fact1164 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1166 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1167 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1166 fact14 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1168 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1169 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1168 fact11 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1170 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ fact1168 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1171 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1170 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1172 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1171 fact26 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1173 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1174 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1175 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic54 _ _ _ fact1173 fact1174 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1176 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1175 fact3 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1177 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1178 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1177 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1179 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1178 fact735 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1180 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2354 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2355 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact29 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1181 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2358 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  propLogic14 _ _ fact0 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1182 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2361 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2362 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic79 _ _ _ fact32 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1183 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1170 fact25 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1185 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2369 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2370 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic61 _ _ _ fact1184 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1186 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2373 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2374 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic80 _ _ _ _ _ fact198 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1187 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2377 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  propLogic14 _ _ fact202 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1188 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2380 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2381 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact37 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1189 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1177 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1190 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1189 fact212 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1191 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1177 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1192 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1191 fact40 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1193 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic54 _ _ _ fact1177 fact9 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1194 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2394 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2395 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact17 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1195 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2398 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2399 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic80 _ _ _ _ _ fact31 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1196 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2402 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2403 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition142
  propLogic63 _ _ _ fact891 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1197 : Nonempty ℚ := by
  have h2407 : Nonempty ℚ := inferInstance
  exact h2407
theorem fact1198 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2406 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2408 : Nonempty ℚ := condition1197
  propLogic76 _ _ _ _ _ _ _ fact384 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1199 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2411 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2412 : Nonempty ℚ := condition1197
  propLogic62 _ _ _ _ _ fact1164 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1200 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1175 fact380 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1201 : TopologyByExample.DSpace ℚ :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1202 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1178 fact1201 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1203 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact1164 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1204 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2423 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2424 : Nonempty ℚ := condition1197
  propLogic69 _ _ _ fact1203 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1205 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact1206 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1205 fact398 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1207 : TopologyByExample.TDSpace ℚ :=
  propLogic6 _ _ fact390 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1208 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1189 fact1207 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1209 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1191 fact416 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1210 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1177 fact390 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1211 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1212 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2437 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2438 : Nonempty ℚ := condition1197
  propLogic26 _ _ _ fact1211 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1213 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ fact1205 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1214 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic10 _ _ fact389 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1215 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic19 _ _ _ fact1213 fact1214 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1216 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic3 _ _ fact1211 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1217 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic45 _ _ _ fact1191 fact1216 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1218 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2451 : Nonempty TopologyByExample.TwoLimitSequence := condition1159
  have _h2452 : Nonempty ℚ := condition1197
  propLogic26 _ _ _ fact1217 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1219 : Finite Prop := inferInstance
theorem fact1220 : AlexandrovDiscrete Prop :=
  propLogic6 _ _ fact1219 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1221 : CompactSpace Prop :=
  propLogic6 _ _ fact1219 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1222 : LocallyCompactSpace Prop :=
  propLogic10 _ _ fact1220 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
theorem fact1223 : TopologyByExample.CoreCompactSpace Prop :=
  propLogic6 _ _ fact1222 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Prop)))
theorem fact1224 : Countable Prop :=
  propLogic6 _ _ fact1219 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact1225 : T0Space Prop := inferInstance
theorem fact1226 : TopologyByExample.SoberSpace Prop :=
  propLogic66 _ _ _ fact1219 fact1225 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
theorem fact1227 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic10 _ _ fact1226 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
theorem fact1228 : TopologyByExample.DSpace Prop :=
  propLogic19 _ _ _ fact1225 fact1227 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
theorem fact1229 : SecondCountableTopology Prop :=
  propLogic10 _ _ fact1219 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1230 : FirstCountableTopology Prop :=
  propLogic6 _ _ fact1229 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1231 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1232 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
theorem fact1233 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic1 _ _ fact1232 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
theorem fact1234 : TopologyByExample.TDSpace Prop :=
  propLogic30 _ _ _ fact1225 fact1220 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Prop)))
theorem fact1235 : ¬(T2Space Prop) :=
  propLogic3 _ _ fact1231 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1236 : ¬(TotallySeparatedSpace Prop) :=
  propLogic3 _ _ fact1235 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1237 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic45 _ _ _ fact1225 fact1236 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1238 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1239 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1240 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1174 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1241 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic81 _ _ _ fact1239 fact1240 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1242 : BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic64 _ _ _ fact1238 fact1241 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1243 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact159 fact900 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1244 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1243 fact162 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1245 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact1244 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1246 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ fact1066 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1247 : CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic81 _ _ _ fact1246 fact1166 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1248 : CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic64 _ _ _ fact1245 fact1247 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1249 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact167 fact76 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1250 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1249 fact171 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1251 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact1250 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1252 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ fact1070 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1253 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic81 _ _ _ fact1252 fact1171 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1254 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic64 _ _ _ fact1251 fact1253 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1255 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact174 fact100 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1256 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1255 fact176 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1257 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact1256 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1258 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ fact1072 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1259 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic81 _ _ _ fact1258 fact1175 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1260 : Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic64 _ _ _ fact1257 fact1259 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1261 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact180 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1262 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact1261 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1263 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic61 _ _ _ fact1262 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1264 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2542 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2543 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic63 _ _ _ fact125 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1265 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic61 _ _ _ fact1264 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1266 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic17 _ _ fact1265 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1267 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic61 _ _ _ fact1266 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1268 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact210 fact131 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1269 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1268 fact218 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1270 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic21 _ _ fact1269 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1271 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic21 _ _ fact1086 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1272 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic81 _ _ _ fact1271 fact1191 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1273 : T0Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic64 _ _ _ fact1270 fact1272 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1274 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2564 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  let : Nonempty TopologyByExample.PosetTwoZeros := h2564
  have h2565 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  let : Nonempty TopologyByExample.NatTopScottSpace := h2565
  have h2563 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2563
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1275 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h2566 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1274
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2566
  have h2562 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h2562
theorem fact1276 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h2567 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition1275
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1277 : ¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic61 _ _ _ fact1276 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1278 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1279 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact1280 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1279 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1281 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1280 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1282 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact168 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1283 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact1282 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1284 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1281 fact1283 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1285 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact1286 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact160 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1287 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1285 fact1286 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1288 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact1289 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1288 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1290 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1289 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1291 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1290 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1292 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1280 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1293 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1292 fact1092 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1294 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1279 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1295 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact1294 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1296 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1295 fact170 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1297 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact1298 : Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1297 fact175 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1299 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact179 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1300 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1301 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1300 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1302 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1279 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1303 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact168 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1304 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1302 fact1303 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1305 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1306 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1288 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1307 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1306 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1308 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact1305 fact1307 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1309 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic59 _ _ _ fact1292 fact1308 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1310 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1309 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1311 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1294 fact169 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1312 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1290 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1313 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1314 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1315 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact1281 fact1314 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1316 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1317 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1315 fact1316 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1318 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact1297 fact1302 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1319 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic44 _ _ _ fact175 fact1303 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1320 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1318 fact1319 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1321 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic11 _ _ _ fact213 fact179 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1322 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact1321 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1323 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1322 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1324 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact1325 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact1324 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1326 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic81 _ _ _ fact1325 fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1327 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1328 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact1327 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1329 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact1305 fact1328 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1330 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic22 _ _ _ fact1324 fact1329 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1331 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1330 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1332 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1333 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact1305 fact1297 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1334 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic31 _ _ _ fact1333 fact1306 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1335 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact1332 fact1334 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1336 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1335 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1337 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic28 _ _ _ fact1321 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1338 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic26 _ _ _ fact1308 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1339 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact149 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1340 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact153 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1341 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic19 _ _ _ fact13 fact160 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1342 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ fact1341 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1343 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact1285 fact1342 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1344 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact1290 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1345 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact1295 fact171 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1346 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact1297 fact176 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1347 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact180 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1348 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact186 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1349 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact1294 fact192 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact1312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1351 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact199 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1352 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1353 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact206 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1354 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact1325 fact218 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1355 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact223 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1356 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1357 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic40 _ _ _ fact845 fact1356 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1358 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic28 _ _ _ fact1357 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1359 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1360 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1359 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1361 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic28 _ _ _ fact1360 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1362 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact1324 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1363 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1364 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1362 fact1363 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1365 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic28 _ _ _ fact1359 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1366 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1290 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1367 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1368 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1367 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1369 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1292 fact1368 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1370 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic10 _ _ fact1368 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1371 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1370 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1372 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1295 fact1371 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1373 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1300 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1374 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1302 fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1375 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1309 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1376 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1294 fact1370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1377 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1312 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1378 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1315 fact809 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1379 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1318 fact798 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1380 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic28 _ _ _ fact1356 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1381 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1325 fact845 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1382 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1330 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1383 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1335 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1384 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1308 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1385 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1386 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1385 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1387 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1388 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic44 _ _ _ fact1385 fact1387 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1389 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1388 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1390 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic19 _ _ _ fact1386 fact1389 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1391 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1362 fact1390 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1392 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1393 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1285 fact1392 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1394 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1395 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1394 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1396 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1302 fact1395 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1397 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic44 _ _ _ fact1385 fact1387 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1398 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1315 fact1397 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1399 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1318 fact1394 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1400 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1401 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ fact1325 fact1400 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1402 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic15 _ _ _ fact944 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1403 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact149 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1404 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1403 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1405 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact153 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1406 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1405 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1407 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2793 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2793
theorem fact1408 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2794 : Nonempty TopologyByExample.KhalimskyLine := condition1407
  have _h2795 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic68 _ _ _ _ _ fact680 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1409 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic61 _ _ _ fact1408 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1410 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1409 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1411 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2802 : Nonempty TopologyByExample.KhalimskyLine := condition1407
  have _h2803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1290 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1412 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic61 _ _ _ fact1411 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1413 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1412 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1414 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1295 fact684 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1415 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1414 fact171 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1416 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact76 fact1415 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1417 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1297 fact685 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1418 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1417 fact176 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1419 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact100 fact1418 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1420 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact180 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1421 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1420 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1422 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1423 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic15 _ _ _ fact1422 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1424 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact186 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1425 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1424 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1426 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1294 fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1427 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1426 fact192 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1428 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact75 fact1427 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1429 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2838 : Nonempty TopologyByExample.KhalimskyLine := condition1407
  have _h2839 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic26 _ _ _ fact1312 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1430 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic61 _ _ _ fact1429 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1431 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1430 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1432 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact199 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1433 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1432 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1434 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact203 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1435 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1434 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1436 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact206 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1437 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1436 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1438 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic15 _ _ _ fact125 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1439 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1325 fact694 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1440 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic64 _ _ _ fact1439 fact218 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1441 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ _ fact131 fact1440 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1442 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic63 _ _ _ fact223 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1443 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact1442 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1444 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h2870 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h2870
theorem fact1445 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2869 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2871 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1444
  propLogic63 _ _ _ fact702 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1446 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic63 _ _ _ fact1445 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1447 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1448 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1447 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1449 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact810 fact703 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1450 : TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1448 fact1449 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1451 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1452 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h2882 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2883 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1444
  propLogic82 _ _ _ _ _ _ _ fact853 fact705 fact708 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1453 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1451 fact1452 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1454 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1448 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1455 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact811 fact704 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1456 : TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1454 fact1455 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1457 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2894 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2895 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1444
  propLogic78 _ _ _ _ _ fact156 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1458 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic63 _ _ _ fact1457 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1459 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1460 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1459 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1461 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact854 fact713 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1462 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1460 fact1461 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1463 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1447 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1464 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1463 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1465 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact167 fact714 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1466 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1464 fact1465 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1467 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1468 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1467 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1469 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2916 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  propLogic14 _ _ fact701 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1470 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic63 _ _ _ fact1469 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1471 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1472 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic18 _ _ _ fact1459 fact1471 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1473 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1472 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1474 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact166 fact705 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1475 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1463 fact1474 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1476 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1477 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic83 _ _ _ _ _ fact813 fact720 fact714 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1478 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1476 fact1477 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1479 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1480 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic11 _ _ _ fact1479 fact1467 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1481 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1480 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1482 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1481 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1483 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2939 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2940 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1444
  propLogic63 _ _ _ fact722 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1484 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic63 _ _ _ fact1483 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1485 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic54 _ _ _ fact210 fact716 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1486 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic64 _ _ _ fact1479 fact1485 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1487 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1488 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1487 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1489 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact1487 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1490 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1489 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1491 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1492 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact1489 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1493 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic45 _ _ _ fact1479 fact1492 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1494 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic61 _ _ _ fact1493 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1495 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic15 _ _ _ fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1496 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1281 fact679 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1497 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1283 fact1496 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1498 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact1408 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1499 : ¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact1411 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1500 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact170 fact1414 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1501 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact175 fact1417 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1502 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1302 fact688 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1503 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1303 fact1502 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1504 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact169 fact1426 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1505 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic84 _ _ _ _ _ fact1315 fact691 fact1295 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1506 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1316 fact1505 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1507 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic19 _ _ _ fact1318 fact692 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1508 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1319 fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1509 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact213 fact1439 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1510 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2993 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h2994 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic63 _ _ _ fact944 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1511 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic63 _ _ _ fact1510 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1512 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact810 fact73 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1513 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1282 fact1512 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1514 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1088 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1515 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact811 fact74 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1516 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1283 fact1515 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1517 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h3009 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h3010 : Nonempty TopologyByExample.NatTopScottSpace := condition121
  propLogic78 _ _ _ _ _ fact156 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1518 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic63 _ _ _ fact1517 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1519 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact161 fact1243 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1520 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact854 fact902 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1521 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1092 fact1520 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1522 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact170 fact1249 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1523 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact175 fact1255 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1524 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact179 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1525 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact800 fact102 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1526 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1303 fact1525 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1527 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1528 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic18 _ _ _ fact160 fact1527 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1529 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1528 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1530 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact166 fact75 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1531 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact169 fact1530 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1532 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic44 _ _ _ fact74 fact89 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1533 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic83 _ _ _ _ _ fact813 fact1532 fact76 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1534 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1316 fact1533 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1535 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic54 _ _ _ fact861 fact101 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1536 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact1319 fact1535 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1537 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1322 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1538 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic63 _ _ _ fact1264 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1539 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic64 _ _ _ fact213 fact1268 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1540 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1097 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1541 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1097 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1542 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1541 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1543 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1321 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1544 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1541 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1545 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic45 _ _ _ fact213 fact1544 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1546 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic61 _ _ _ fact1545 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact1547 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact1548 : ¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic28 _ _ _ fact1547 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1549 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic85 _ _ fact388 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact1550 : TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic81 _ _ _ fact711 fact1549 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1551 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact1552 : ¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic28 _ _ _ fact1551 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1553 : ¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic26 _ _ _ fact715 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1554 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact1555 : RegularSpace ℚ :=
  propLogic10 _ _ fact387 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact1556 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic86 _ _ _ fact388 fact1555 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact1557 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic10 _ _ fact1556 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1558 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic19 _ _ _ fact1554 fact1557 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1559 : TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic81 _ _ _ fact706 fact1558 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1560 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic87 _ _ fact387 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact1561 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic81 _ _ _ fact720 fact1560 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1562 : T0Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic81 _ _ _ fact716 fact1554 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1563 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic81 _ _ _ fact708 fact1557 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1564 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ _ fact863 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1565 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact156 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1566 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact800 fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1567 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact813 fact809 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1568 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact861 fact798 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1569 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact210 fact845 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1570 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic27 _ _ _ fact1565 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1571 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic15 _ _ _ fact793 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1572 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic20 _ _ _ fact797 fact1566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1573 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic20 _ _ _ fact808 fact1567 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1574 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic20 _ _ _ fact796 fact1568 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1575 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic15 _ _ _ fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1576 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic20 _ _ _ fact840 fact1569 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1577 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic15 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1578 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1579 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic15 _ _ _ fact1578 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1580 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1581 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic10 _ _ fact1580 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1582 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact1581 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1583 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1584 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1583 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1585 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic10 _ _ fact1584 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1586 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1585 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1587 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic81 _ _ _ fact167 fact1586 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1588 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic20 _ _ _ fact1582 fact1587 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1589 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic15 _ _ _ fact793 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1590 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1591 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic28 _ _ _ fact1590 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1592 : ¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic27 _ _ _ fact1591 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1593 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1594 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic81 _ _ _ fact813 fact1593 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1595 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic20 _ _ _ fact808 fact1594 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1596 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic3 _ _ fact1590 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1597 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic28 _ _ _ fact1596 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1598 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic27 _ _ _ fact1597 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1599 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1600 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic81 _ _ _ fact210 fact1599 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1601 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic20 _ _ _ fact840 fact1600 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1602 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1603 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic58 _ _ _ _ fact840 fact796 fact1602 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1604 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1603 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1605 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1606 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1605 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1607 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1606 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1608 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1609 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1608 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1610 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic28 _ _ _ fact1359 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1611 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1612 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1367 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1613 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1611 fact1612 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1614 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1578 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1615 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1605 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1616 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1582 fact1371 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1617 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact793 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1618 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact797 fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1619 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact1581 fact1370 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1620 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact808 fact809 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1621 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact796 fact798 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1622 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact842 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1623 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1624 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact1623 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1625 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic81 _ _ _ fact840 fact845 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1626 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact841 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1627 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact801 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1628 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1627 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1629 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact1628 fact1363 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1630 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h3211 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h3211
theorem fact1631 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h3210 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h3212 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1630
  propLogic70 _ _ _ _ _ _ _ fact853 fact1386 fact1389 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1632 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic64 _ _ _ fact1451 fact1631 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1633 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic64 _ _ _ fact1629 fact1632 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1634 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h3219 : Nonempty TopologyByExample.PosetTwoZeros := condition189
  have _h3220 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1630
  propLogic62 _ _ _ _ _ fact156 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1635 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic63 _ _ _ fact1634 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1636 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic63 _ _ _ fact1635 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1637 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1467 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1638 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic63 _ _ _ fact1637 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1639 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact803 fact799 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1640 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact1447 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1641 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic19 _ _ _ fact800 fact1395 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1642 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic64 _ _ _ fact1640 fact1641 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1643 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic64 _ _ _ fact1639 fact1642 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1644 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact822 fact809 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1645 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ _ _ fact813 fact1397 fact167 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1646 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic64 _ _ _ fact1476 fact1645 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1647 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic64 _ _ _ fact1644 fact1646 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1648 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact835 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1649 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic61 _ _ _ fact1648 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1650 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1481 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1651 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic63 _ _ _ fact1650 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1652 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic64 _ _ _ fact846 fact845 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1653 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic19 _ _ _ fact210 fact1400 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1654 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic64 _ _ _ fact1479 fact1653 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1655 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic64 _ _ _ fact1652 fact1654 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1656 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1657 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic63 _ _ _ fact1656 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1658 : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact1098 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1659 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1660 : CountablyCompactSpace Circle :=
  propLogic10 _ _ fact1659 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1661 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1662 : RegularSpace Circle :=
  propLogic10 _ _ fact1661 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1663 : BaireSpace Circle :=
  propLogic19 _ _ _ fact1660 fact1662 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1664 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1665 : LocallyCompactSpace Circle :=
  propLogic23 _ _ _ fact1664 fact1659 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1666 : T2Space Circle :=
  propLogic10 _ _ fact1661 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1667 : TopologyByExample.KCSpace Circle :=
  propLogic6 _ _ fact1666 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1668 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic10 _ _ fact1667 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1669 : Nonempty Circle := by
  have h3284 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h3284
theorem fact1670 : BaireSpace (Circle × Circle) :=
  have _h3285 : Nonempty Circle := condition1669
  have _h3286 : Nonempty Circle := condition1669
  propLogic88 _ _ _ _ _ fact1663 fact1665 fact1668 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1671 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1672 : BaireSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact1671 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1673 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic85 _ _ fact1672 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1674 : BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1670 fact1673 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1675 : T2Space (Circle × Circle) :=
  propLogic89 _ _ fact1666 fact1666 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1676 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic6 _ _ fact1675 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1677 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic6 _ _ fact1676 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1678 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1679 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ fact1678 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1680 : TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1677 fact1679 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1681 : CompactSpace (Circle × Circle) :=
  propLogic89 _ _ fact1659 fact1659 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1682 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact1683 : CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1681 fact1682 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1684 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1685 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1684 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1686 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1687 : ¬(Countable Circle) :=
  propLogic91 _ _ _ fact1685 fact1686 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1688 : ¬(Countable (Circle × Circle)) :=
  have _h3315 : Nonempty Circle := condition1669
  have _h3316 : Nonempty Circle := condition1669
  propLogic92 _ _ fact1687 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1689 : ¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic26 _ _ _ fact1688 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1690 : T1Space Circle :=
  propLogic6 _ _ fact1666 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1691 : TopologyByExample.DSpace Circle :=
  propLogic6 _ _ fact1690 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1692 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic89 _ _ fact1691 fact1691 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1693 : T1Space TopologyByExample.ArensFort :=
  propLogic6 _ _ fact1678 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1694 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact1693 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1695 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1694 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1696 : TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1692 fact1695 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1697 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1698 : ¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic28 _ _ _ fact1697 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1699 : TopologyByExample.TDSpace Circle :=
  propLogic6 _ _ fact1690 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1700 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic89 _ _ fact1699 fact1699 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1701 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1694 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1702 : TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1700 fact1701 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1703 : TopologicalSpace.SeparableSpace Circle :=
  propLogic23 _ _ _ fact1664 fact1659 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1704 : T0Space Circle :=
  propLogic23 _ _ _ fact1703 fact1686 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1705 : T0Space (Circle × Circle) :=
  propLogic89 _ _ fact1704 fact1704 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1706 : T0Space TopologyByExample.ArensFort :=
  propLogic10 _ _ fact1671 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1707 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact1706 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1708 : T0Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1705 fact1707 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1709 : T1Space (Circle × Circle) :=
  propLogic89 _ _ fact1690 fact1690 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1710 : T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1709 fact1694 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1711 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic89 _ _ fact1668 fact1668 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
theorem fact1712 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic93 _ _ _ _ _ _ _ _ _ _ fact1678 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1713 : TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic81 _ _ _ fact1711 fact1712 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1714 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h3368 : Nonempty TopologyByExample.KhalimskyLine := condition1407
  have _h3369 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition923
  propLogic70 _ _ _ _ _ _ _ fact1362 fact683 fact699 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1715 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1451 fact1714 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1716 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1363 fact1715 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1717 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic15 _ _ _ fact1359 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1718 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact1408 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1719 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic27 _ _ _ fact1718 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1720 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact1411 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1721 : ¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic27 _ _ _ fact1720 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1722 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1464 fact1414 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1723 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1371 fact1722 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1724 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact1725 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1726 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1725 fact1417 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1727 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1724 fact1726 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1728 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1640 fact1502 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1729 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact799 fact1728 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1730 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1463 fact1426 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1731 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact1370 fact1730 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1732 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1476 fact1505 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1733 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact809 fact1732 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1734 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic44 _ _ _ fact1725 fact1640 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1735 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1734 fact1507 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1736 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact798 fact1735 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1737 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic20 _ _ _ fact1479 fact1439 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1738 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic20 _ _ _ fact845 fact1737 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1739 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact1363 fact1451 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1740 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1390 fact1739 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1741 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1459 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1742 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact1612 fact1741 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1743 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1392 fact1742 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1744 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1745 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1367 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1746 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1459 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1747 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact1745 fact1746 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1748 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1744 fact1747 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1749 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic63 _ _ _ fact1467 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1750 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic27 _ _ _ fact1749 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1751 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact799 fact1640 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1752 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1395 fact1751 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1753 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact809 fact1476 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1754 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1397 fact1753 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1755 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact798 fact1734 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1756 : SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1394 fact1755 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1757 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic63 _ _ _ fact1481 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1758 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic27 _ _ _ fact1757 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1759 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic64 _ _ _ fact845 fact1479 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1760 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact1400 fact1759 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1761 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic63 _ _ _ fact1480 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1762 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic27 _ _ _ fact1761 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1763 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
theorem fact1764 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1763 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
theorem fact1765 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1764 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
theorem fact1766 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
theorem fact1767 : T1Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1766 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
theorem fact1768 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1767 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
theorem fact1769 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic18 _ _ _ fact1768 fact1765 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1770 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1769 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
theorem fact1771 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1772 : Nonempty TopologyByExample.Tangora := by
  have h3472 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h3472
theorem fact1773 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h3473 : Nonempty TopologyByExample.Tangora := condition1772
  propLogic1 _ _ fact1771 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
theorem fact1774 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
theorem fact1775 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic94 _ _ fact1774 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1776 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
theorem fact1777 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
theorem fact1778 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1777 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
theorem fact1779 : T25Space TopologyByExample.Tangora :=
  propLogic10 _ _ fact1778 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
theorem fact1780 : T2Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1779 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
theorem fact1781 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1780 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
theorem fact1782 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1781 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
theorem fact1783 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
theorem fact1784 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1783 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
theorem fact1785 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1784 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
theorem fact1786 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
theorem fact1787 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1786 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
theorem fact1788 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1787 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1789 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1788 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
theorem fact1790 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ _ fact1781 fact1789 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
theorem fact1791 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
theorem fact1792 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1780 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
theorem fact1793 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic11 _ _ _ fact1780 fact1787 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1794 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1793 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1795 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic40 _ _ _ fact1792 fact1794 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1796 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1775 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
theorem fact1797 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic94 _ _ fact1776 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1798 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1767 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1799 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h3515 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h3514 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic59 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact1791 fact1763 h3515
  exact h3514
theorem fact1800 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic35 _ _ _ fact1767 fact1799 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
theorem fact1801 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
theorem fact1802 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1797 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
theorem fact1803 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1785 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
theorem fact1804 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic18 _ _ _ fact1768 fact1765 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1805 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic3 _ _ fact1802 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
theorem fact1806 : T0Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1767 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
theorem fact1807 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic10 _ _ fact1781 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
theorem fact1808 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact254 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1809 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact1808 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1810 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1811 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1812 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic18 _ _ _ fact301 fact1809 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1813 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1814 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic6 _ _ fact1813 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1815 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1816 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic18 _ _ _ fact301 fact1809 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1817 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1818 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic38 _ _ _ fact772 fact1810 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1819 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic10 _ _ fact1817 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1820 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic38 _ _ _ fact257 fact254 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1821 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1822 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic58 _ _ _ _ fact1400 fact1394 fact1821 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1823 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1824 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1823 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1825 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1386 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1826 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1827 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1826 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1828 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1827 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1829 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1828 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1830 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact1831 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic3 _ _ fact1827 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1832 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic38 _ _ _ fact1386 fact1823 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1833 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1834 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1835 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic10 _ _ fact1834 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1836 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1837 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1838 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact1837 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1839 : ¬(BaireSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic95 _ _ _ _ _ fact1833 fact1835 fact1836 fact1838 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1840 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact1841 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1840 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1842 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1843 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1836 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1844 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic10 _ _ fact1833 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1845 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic4 _ _ _ fact1844 fact1838 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1846 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic35 _ _ _ fact1843 fact1845 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1847 : TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic10 _ _ fact1840 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1848 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1849 : ¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic71 _ _ _ _ fact1834 fact1847 fact1848 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1850 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic40 _ _ _ fact1847 fact1849 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1851 : TopologyByExample.DSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1836 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1852 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact1848 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1853 : ¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic96 _ _ _ _ fact1833 fact1836 fact1838 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1854 : TopologyByExample.TDSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1836 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1855 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic33 _ _ _ fact1833 fact1838 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
