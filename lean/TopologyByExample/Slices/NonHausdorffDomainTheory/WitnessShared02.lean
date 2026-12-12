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
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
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
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainFullT4
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.Helly
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.Torus
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.ComplementTopologyDispersion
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
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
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
public import TopologyByExample.Theorems.ScatteredGaps
public import TopologyByExample.Theorems.ScottCompleteLattice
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
theorem fact0 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact1 : T2Space ℚ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact2 : T1Space ℚ :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact3 : FirstCountableTopology ℚ :=
  propLogic12 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact4 : FrechetUrysohnSpace ℚ :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact5 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact6 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact7 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic5 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact8 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic40 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
theorem fact9 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact8 («conditional_rule.alexandroff-duplicate-anticompact» (X := (ℚ)))
theorem fact10 : BaireSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (ℚ)))
theorem fact11 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact12 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact11 («conditional_rule.alexandroff-duplicate-compact» (X := (ℚ)))
theorem fact13 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact14 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact15 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact14 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℚ)))
theorem fact16 : TopologyByExample.SoberSpace ℚ :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact17 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic44 _ _ _ fact16 fact13 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact18 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact17 («conditional_rule.alexandroff-duplicate-core-compact» (X := (ℚ)))
theorem fact19 : Countable ℚ := inferInstance
theorem fact20 : Countable (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact19 («conditional_rule.alexandroff-duplicate-countable» (X := (ℚ)))
theorem fact21 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact6 («conditional_rule.alexandroff-duplicate-discrete» (X := (ℚ)))
theorem fact22 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact23 : ¬(Finite ℚ) :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact24 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact23 («conditional_rule.alexandroff-duplicate-finite» (X := (ℚ)))
theorem fact25 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic52 _ _ _ fact2 fact3 («conditional_rule.alexandroff-duplicate-first-countable» (X := (ℚ)))
theorem fact26 : TopologyByExample.KCSpace ℚ :=
  propLogic12 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact27 : TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact26 («conditional_rule.alexandroff-duplicate-kc-space» (X := (ℚ)))
theorem fact28 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact13 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (ℚ)))
theorem fact29 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact12 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact30 : T2Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact1 («conditional_rule.alexandroff-duplicate-t2» (X := (ℚ)))
theorem fact31 : TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic12 _ _ fact30 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact32 : T0Space ℚ :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact33 : T0Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact32 («conditional_rule.alexandroff-duplicate-t0» (X := (ℚ)))
theorem fact34 : T1Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact2 («conditional_rule.alexandroff-duplicate-t1» (X := (ℚ)))
theorem fact35 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact36 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact37 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact38 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact39 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact40 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact41 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact42 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact40 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact43 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact44 : CountablyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact45 : ¬(RegularSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic41 _ _ _ fact44 fact39 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact46 : ¬(CompletelyRegularSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact45 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact47 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact43 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact48 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact47 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact49 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact50 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact51 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact50 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact52 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact53 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact54 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact55 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact56 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact35 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact57 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact58 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact50 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact59 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact50 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact60 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact61 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact60 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact62 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic41 _ _ _ fact40 fact52 (fun _ _ ↦ «conditional_rule.noetherian-unique-sequential-limits-implies-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact63 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic48 _ _ _ fact59 fact61 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact64 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact65 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact64 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact66 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact67 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact68 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic0 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact69 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic51 _ _ _ fact67 fact68 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact70 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact71 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact72 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact71 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact73 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact74 : T0Space TopologyByExample.ArensSpace :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact75 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic36 _ _ _ fact73 fact74 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact76 : T2Space TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact77 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact78 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact77 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact79 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact80 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact79 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact81 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h127 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h124 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic48 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact80 fact65 h127
  exact h124
theorem fact82 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic114 _ _ _ _ fact76 fact67 fact81 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact83 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic4 _ _ _ _ fact67 fact76 fact68 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact84 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact85 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic63 _ _ _ fact71 fact74 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact86 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic44 _ _ _ fact85 fact83 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact87 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact88 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic3 _ _ _ fact74 fact87 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact89 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact90 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic54 _ _ _ fact71 fact89 (fun _ _ ↦ «conditional_rule.noetherian-scattered-implies-finite» (X := (TopologyByExample.ArensSpace)))
theorem fact91 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact92 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic29 _ _ _ fact91 fact66 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact93 : T1Space TopologyByExample.ArensSpace :=
  propLogic12 _ _ fact76 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact94 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact95 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact96 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact95 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition97 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h158 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h158
  have h159 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h158
    exact (inferInstance))
  let : Nonempty Bool := h159
  have h157 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h158
    let h_nonempty := h159
    exact (inferInstance))
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition98 : Nonempty TopologyByExample.NatUpperSpace := by
  have h161 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h161
theorem fact99 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h160 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h162 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact96 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact100 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic19 _ _ fact99 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact101 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h167 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h168 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact95 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact102 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact101 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact103 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact104 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact105 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact106 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic29 _ _ _ fact105 fact96 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact107 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h180 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h181 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact106 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact108 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact107 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact109 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact110 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h186 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h187 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic78 _ _ _ _ _ fact109 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact111 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact110 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact112 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h195 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h195
  have h196 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h195
    exact (inferInstance))
  let : Nonempty Bool := h196
  (by
    let I := Bool
    let h_nontrivial := h195
    let h_nonempty := h196
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact113 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact114 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact113 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact115 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h199 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h200 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact114 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact116 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact117 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h205 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h206 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact94 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact118 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact117 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact119 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact120 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact119 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact121 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact122 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact123 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact122 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact124 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact120 fact123 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact125 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact124 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact126 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact127 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact126 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact128 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact129 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic25 _ _ _ fact127 fact128 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact130 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h229 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h230 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact129 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact131 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact130 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact132 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact133 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h235 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h236 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact132 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact134 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact133 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact135 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact109 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact136 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact137 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h245 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h246 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact136 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact138 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact137 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact139 : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem fact140 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact141 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact139 fact140 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact142 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact141 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition143 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := by
  have h258 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h258
  have h259 : Nonempty TopologyByExample.NatUpperSpace := condition98
  let : Nonempty TopologyByExample.NatUpperSpace := h259
  have h257 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h257
theorem fact144 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h260 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition143
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact146 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h266 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h267 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact145 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact147 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact146 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic29 _ _ _ fact105 fact96 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact149 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h274 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h275 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic35 _ _ _ _ _ fact148 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact150 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact149 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact151 : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h281 : Finite Bool := inferInstance
  let : Finite Bool := h281
  have h282 : Countable Bool := (by
    let I := Bool
    let h_finite := h281
    exact (inferInstance))
  let : Countable Bool := h282
  (by
    let I := Bool
    let h_finite := h281
    let h_countable := h282
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem fact152 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact153 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic14 _ _ _ fact152 fact140 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact154 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact151 fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact155 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact154 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact156 : PreirreducibleSpace TopologyByExample.NatUpperSpace := TopologyByExample.NatUpperSpace.preirreducibleSpace
theorem fact157 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact158 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic5 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.NatUpperSpace)))
theorem fact159 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h291 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h292 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact158 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact160 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact159 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact161 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact162 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic36 _ _ _ fact161 fact121 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact163 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact105 fact162 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact164 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact163 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact165 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact166 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact165 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact167 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact166 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact168 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h308 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition143
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact169 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h311 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition143
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact170 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic41 _ _ _ fact161 fact132 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact171 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h317 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h318 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic70 _ _ _ _ _ fact170 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact172 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact171 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact173 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  have _h322 : Nonempty ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) := condition143
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact174 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact175 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact176 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition177 : Nonempty TopologyByExample.Telophase := by
  have h330 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h330
theorem fact178 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h331 : Nonempty TopologyByExample.Telophase := condition177
  have _h332 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact176 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact179 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic19 _ _ fact178 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact180 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h337 : Nonempty TopologyByExample.Telophase := condition177
  have _h338 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact175 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact181 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact180 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact182 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact183 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact184 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact183 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact185 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic29 _ _ _ fact184 fact176 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact186 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h349 : Nonempty TopologyByExample.Telophase := condition177
  have _h350 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact185 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact187 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact186 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact188 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact189 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h355 : Nonempty TopologyByExample.Telophase := condition177
  have _h356 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic21 _ _ _ _ _ fact188 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact190 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact189 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact191 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact192 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact193 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact192 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact194 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact191 fact193 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact195 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact194 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact196 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h367 : Nonempty TopologyByExample.Telophase := condition177
  have _h368 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact174 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact197 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact196 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact198 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact199 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact198 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact200 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact199 fact123 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact201 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact200 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact202 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact203 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact202 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact204 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact205 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic25 _ _ _ fact203 fact204 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact206 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h383 : Nonempty TopologyByExample.Telophase := condition177
  have _h384 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact205 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact207 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact206 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact208 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h389 : Nonempty TopologyByExample.Telophase := condition177
  have _h390 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact132 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact209 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact208 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact210 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact211 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h395 : Nonempty TopologyByExample.Telophase := condition177
  have _h396 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact210 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact212 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact211 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact213 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact214 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic12 _ _ fact213 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact215 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact214 fact140 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact216 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact215 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition217 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := by
  have h407 : Nonempty TopologyByExample.Telophase := condition177
  let : Nonempty TopologyByExample.Telophase := h407
  have h408 : Nonempty TopologyByExample.NatUpperSpace := condition98
  let : Nonempty TopologyByExample.NatUpperSpace := h408
  have h406 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h406
theorem fact218 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h409 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition217
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact219 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact220 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h415 : Nonempty TopologyByExample.Telophase := condition177
  have _h416 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic24 _ _ _ fact219 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact221 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact220 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact222 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic29 _ _ _ fact184 fact176 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact223 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h423 : Nonempty TopologyByExample.Telophase := condition177
  have _h424 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic108 _ _ _ _ _ fact222 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact224 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact223 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact225 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact213 fact153 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact226 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact225 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact227 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h433 : Nonempty TopologyByExample.Telophase := condition177
  have _h434 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact158 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact228 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact227 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact229 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact184 fact162 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact230 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact229 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact231 : T0Space TopologyByExample.Telophase :=
  propLogic12 _ _ fact183 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact232 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact231 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact233 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ fact232 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact234 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h448 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition217
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact235 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h451 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition217
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact236 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h455 : Nonempty TopologyByExample.Telophase := condition177
  have _h456 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic26 _ _ _ _ _ fact170 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact237 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic20 _ _ fact236 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact238 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h460 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition217
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact239 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact240 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact241 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic44 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact242 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact241 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact243 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic19 _ _ fact242 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h472 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h472
theorem fact245 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h473 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h474 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact38 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact246 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact245 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact247 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact246 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact248 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact247 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact249 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact250 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h485 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h486 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact37 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact251 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact250 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact252 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact251 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact253 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact252 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact254 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact255 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact254 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact256 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact257 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact40 fact192 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact258 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic12 _ _ fact257 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact259 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact256 fact258 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact260 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact255 fact259 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact261 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact262 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact263 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact264 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact265 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact266 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact265 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact267 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact266 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact268 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact269 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact268 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact270 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact269 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact271 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact270 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact272 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact273 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact274 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic12 _ _ fact273 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact275 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact48 fact123 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact276 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact274 fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact277 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact271 fact276 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact278 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ fact277 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact279 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact280 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact281 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact49 fact152 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact282 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact280 fact281 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact283 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact279 fact282 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact284 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ fact283 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact285 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h543 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h544 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact132 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact286 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact285 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact287 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact286 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact288 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact287 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact289 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact290 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact289 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact291 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact290 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact292 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h557 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic7 _ _ fact35 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact293 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact294 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact293 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact295 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact294 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition296 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h564 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h564
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition297 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h565 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  let : Nonempty TopologyByExample.NatTopScottSpace := h565
  have h563 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h563
theorem fact298 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h566 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition297
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact299 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact47 fact122 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact300 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact273 fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact301 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact270 fact300 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact302 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ fact301 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact303 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact304 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact303 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact305 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact304 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact305 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact307 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h588 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h589 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic35 _ _ _ _ _ fact55 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact308 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact307 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact309 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact308 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic27 _ _ _ fact309 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact311 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h598 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic7 _ _ fact56 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact312 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact313 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact312 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact314 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact313 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact315 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h607 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h608 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact57 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact316 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact317 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact316 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact318 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact317 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact319 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact240 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact320 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact319 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact321 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact322 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact321 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact323 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact59 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact324 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact322 fact323 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact325 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact239 fact324 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact326 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic23 _ _ fact325 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact327 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h628 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition297
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact328 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h631 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition297
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact329 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h637 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h638 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic35 _ _ _ _ _ fact53 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact330 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact331 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact332 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic20 _ _ fact331 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact333 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h644 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition297
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact334 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h649 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h650 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact36 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact335 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact334 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact336 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact335 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact337 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact245 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact338 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact337 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact339 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact340 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact250 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact341 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact340 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact342 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition343 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h667 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h667
theorem fact344 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h668 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h669 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic21 _ _ _ _ _ fact342 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact345 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact344 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact346 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact345 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact347 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact348 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact254 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact349 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact347 fact348 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact350 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact42 fact193 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact351 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact349 fact350 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact352 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact351 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact353 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact354 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact355 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic12 _ _ fact354 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact356 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact355 fact271 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact357 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact356 fact275 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact358 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact357 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact359 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact360 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact359 fact279 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact361 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact360 fact281 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact362 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact361 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact363 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact285 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact364 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact363 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact365 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h706 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h707 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact52 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact366 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact365 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact367 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact368 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact369 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition370 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h718 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  let : Nonempty TopologyByExample.PosetTwoZeros := h718
  have h719 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  let : Nonempty TopologyByExample.NatTopScottSpace := h719
  have h717 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h717
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition371 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h720 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition370
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h720
  have h716 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h716
theorem fact372 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h721 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition371
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact373 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact354 fact270 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact374 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact373 fact299 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact375 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact374 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact376 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact342 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact377 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h734 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h735 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic24 _ _ _ fact376 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact377 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact379 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact380 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact307 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact381 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact380 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact382 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact383 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact382 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact384 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact315 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact385 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact384 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact386 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h754 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h755 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic18 _ _ _ fact240 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact387 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact386 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact388 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact387 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact389 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact390 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact391 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact390 fact239 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact392 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact391 fact323 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact393 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact392 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact394 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h768 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition371
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact395 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h771 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition371
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact396 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact329 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact397 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact396 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact398 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h778 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition371
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact399 : PreirreducibleSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact400 : Countable TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact401 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact402 : T1Space TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact403 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_compactSpace
theorem fact404 : ¬(Finite TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact405 : ¬(Subsingleton TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact404 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact406 : ¬(BaireSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic107 _ _ _ _ _ fact399 fact401 fact402 fact405 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact407 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact408 : TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact407 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact409 : TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact410 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
theorem fact411 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic50 _ _ _ _ _ fact400 fact408 fact409 fact410 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact412 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic5 _ _ _ fact407 fact410 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact413 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic51 _ _ _ fact400 fact412 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact414 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact415 : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact416 : FirstCountableTopology TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact415 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact417 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic49 _ _ _ _ fact400 fact407 fact410 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact418 : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact419 : ¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact417 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact420 : T0Space TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact402 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact421 : ¬(T2Space TopologyByExample.CofiniteLeftRayRat) :=
  propLogic53 _ _ _ _ fact400 fact407 fact412 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact422 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic20 _ _ fact28 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact423 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact424 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic20 _ _ fact15 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact425 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact426 : BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic23 _ _ fact10 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact427 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic1 _ _ fact422 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact428 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic43 _ _ _ fact27 fact9 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact429 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic9 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact430 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic20 _ _ fact18 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact431 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic23 _ _ fact20 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact432 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic23 _ _ fact34 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact433 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic12 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact434 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic20 _ _ fact24 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact435 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic115 _ _ _ _ fact20 fact25 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact436 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic46 _ _ fact21 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact437 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic20 _ _ fact29 («conditional_rule.cofinite-point-noetherian» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact438 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic47 _ _ _ _ fact431 fact435 fact422 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact439 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic14 _ _ _ fact431 fact435 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact440 : TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic23 _ _ fact31 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact441 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic12 _ _ fact432 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact442 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic23 _ _ fact33 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact443 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic46 _ _ fact21 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact444 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic0 _ _ fact443 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact445 : TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic2 _ _ fact440 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact446 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic48 _ _ _ fact442 fact444 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact447 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact448 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact449 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact450 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact451 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic12 _ _ fact450 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact452 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact453 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic116 _ _ fact452 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition454 : Nonempty TopologyByExample.CountableCoreExample.Point := by
  have h869 : Nonempty TopologyByExample.CountableCoreExample.Point := inferInstance
  exact h869
theorem fact455 : ¬(BaireSpace TopologyByExample.CountableCoreExample.Point) :=
  have _h870 : Nonempty TopologyByExample.CountableCoreExample.Point := condition454
  propLogic117 _ _ _ _ _ fact447 fact449 fact451 fact453 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-td-nonempty-implies-isolated-point» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact456 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact457 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact458 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact459 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact460 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact461 : LocallyConnectedSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic2 _ _ fact447 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact462 : TopologicalSpace.SeparableSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact463 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact464 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact463 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact465 : ¬(ZeroDimensionalSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic118 _ _ _ _ fact461 fact462 fact464 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-separable-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact466 : ¬(CompletelyRegularSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic51 _ _ _ fact448 fact465 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact467 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact468 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact469 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact464 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact470 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact471 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact456 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact472 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic48 _ _ _ fact467 fact459 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact473 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic12 _ _ fact450 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact474 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact475 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic48 _ _ _ fact467 fact459 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact476 : T0Space TopologyByExample.CountableScottLattice.Space := inferInstance
theorem fact477 : TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.wellFilteredSpace
theorem fact478 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space) := TopologyByExample.CountableScottLattice.not_soberSpace
theorem fact479 : ¬(FirstCountableTopology TopologyByExample.CountableScottLattice.Space) :=
  propLogic119 _ _ _ _ fact476 fact477 fact478 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact480 : ¬(AlexandrovDiscrete TopologyByExample.CountableScottLattice.Space) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact481 : ¬(LocallyCompactSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic120 _ _ _ _ fact476 fact477 fact478 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact482 : ¬(TopologyByExample.CSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact483 : ¬(TopologyByExample.BSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic1 _ _ fact482 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact484 : BaireSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.baireSpace
theorem fact485 : TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.coherentSpace
theorem fact486 : CompactSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.compactSpace
theorem fact487 : ¬(PrespectralSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic1 _ _ fact481 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact488 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic120 _ _ _ _ fact476 fact477 fact478 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact489 : Countable TopologyByExample.CountableScottLattice.Space := inferInstance
theorem fact490 : CountablyCompactSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact491 : TopologyByExample.DSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic3 _ _ _ fact476 fact477 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact492 : ¬(Finite TopologyByExample.CountableScottLattice.Space) :=
  propLogic40 _ _ _ fact476 fact478 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact493 : TopologyByExample.UltraconnectedSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.CountableScottLattice.ultraconnectedSpace
theorem fact494 : NormalSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic12 _ _ fact493 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact495 : ¬(PerfectlyNormalSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic17 _ _ _ fact490 fact479 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact496 : ¬(T1Space TopologyByExample.CountableScottLattice.Space) :=
  propLogic80 _ _ _ _ fact489 fact494 fact495 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact497 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic0 _ _ fact496 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact498 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic1 _ _ fact497 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact499 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic0 _ _ fact487 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact500 : TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.scottTopologySpace
theorem fact501 : ¬(SecondCountableTopology TopologyByExample.CountableScottLattice.Space) :=
  propLogic0 _ _ fact479 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact502 : ¬(TopologyByExample.TDSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic5 _ _ _ fact500 fact480 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact503 : ¬(T2Space TopologyByExample.CountableScottLattice.Space) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact504 : ¬(TotallySeparatedSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic0 _ _ fact503 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact505 : ¬(ZeroDimensionalSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic48 _ _ _ fact476 fact504 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact506 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact507 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact508 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact507 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact509 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact510 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact511 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact510 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact512 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact513 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact512 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact514 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic59 _ _ _ _ _ fact508 fact509 fact511 fact513 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact515 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic7 _ _ fact514 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact516 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic11 _ _ fact509 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact517 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact518 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic11 _ _ fact517 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact519 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic11 _ _ fact510 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact520 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact519 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact521 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic52 _ _ _ fact510 fact508 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact522 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic6 _ _ fact513 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact523 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic14 _ _ _ fact518 fact521 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact524 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic48 _ _ _ fact509 fact513 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact525 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic7 _ _ fact524 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact526 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact519 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact527 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact510 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact528 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic11 _ _ fact527 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact529 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic48 _ _ _ fact509 fact513 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic6 _ _ fact529 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact531 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact532 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact533 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact534 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact535 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact536 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact537 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact538 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact539 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact538 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact540 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact541 : ¬(TopologyByExample.HasDispersionPoint (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition542 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := by
  have h998 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := by nonempty_of_literal (TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter)
  exact h998
theorem fact543 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  have _h999 : Nonempty (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := condition542
  propLogic0 _ _ fact541 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-dispersion-point» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact544 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic107 _ _ _ _ _ fact537 fact539 fact540 fact543 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact545 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact534 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact546 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact547 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact548 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact549 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact537 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact550 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic51 _ _ _ fact549 fact543 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact551 : ¬(CompletelyRegularSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic40 _ _ _ fact548 fact550 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact552 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact553 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic62 _ _ _ _ _ fact538 fact545 fact552 fact532 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact554 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact531 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact555 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact556 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic63 _ _ _ fact534 fact540 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact557 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic29 _ _ _ fact556 fact554 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact558 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact557 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact559 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic63 _ _ _ fact534 fact540 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact560 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact546 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact561 : ¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic54 _ _ _ fact556 fact554 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact562 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ _ _ fact538 fact561 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact563 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact558 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact564 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact565 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ fact540 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact566 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact567 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact566 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact568 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact559 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact569 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic48 _ _ _ fact548 fact567 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact570 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact571 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact570 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact572 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact573 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact572 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact574 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact575 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact576 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact577 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact578 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact579 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact573 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact580 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact581 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact582 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact583 : PreirreducibleSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.JohnstoneDcpoSpace.preirreducibleSpace
theorem fact584 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact585 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact586 : LocallyConnectedSpace TopologyByExample.JohnstoneDcpoSpace :=
  propLogic2 _ _ fact583 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact587 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact578 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact588 : ¬(ParacompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic5 _ _ _ fact583 fact578 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact589 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact590 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact570 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact591 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact592 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact593 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact594 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact595 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact594 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact596 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic17 _ _ _ fact586 fact588 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact597 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact598 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact597 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact599 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic1 _ _ fact598 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact600 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact601 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact602 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic41 _ _ _ fact600 fact601 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact603 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact602 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact604 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact605 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact604 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact606 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
theorem fact607 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic12 _ _ fact600 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact608 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic12 _ _ fact607 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact609 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact610 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact611 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact610 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact612 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact603 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact613 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact601 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact614 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
theorem fact615 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic12 _ _ fact600 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact616 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic44 _ _ _ fact615 fact603 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact617 : T1Space TopologyByExample.KTopology :=
  propLogic12 _ _ fact600 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact618 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact619 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic37 _ _ _ fact617 fact618 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact620 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic12 _ _ fact617 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact621 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h1114 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h1113 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic87 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact614 fact597 h1114
  exact h1113
theorem fact622 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic40 _ _ _ fact617 fact621 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact623 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact624 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic12 _ _ fact623 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact625 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact609 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact626 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic87 _ _ _ fact614 fact625 (fun _ _ ↦ «conditional_rule.noetherian-connected-implies-strongly-connected» (X := (TopologyByExample.KTopology)))
theorem fact627 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic12 _ _ fact617 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact628 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic29 _ _ _ fact627 fact599 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact629 : T0Space TopologyByExample.KTopology :=
  propLogic12 _ _ fact617 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact630 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic2 _ _ fact607 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
theorem fact631 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact613 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
theorem fact632 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact633 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact632 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact634 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact192 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact635 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact192 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact636 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic29 _ _ _ fact192 fact210 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact637 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact638 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact639 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact638 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact640 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact639 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact641 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic48 _ _ _ fact161 fact640 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact642 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact643 : ¬(AlexandrovDiscrete (OnePoint ℚ)) :=
  propLogic1 _ _ fact642 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact644 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic109 _ _ _ _ _ _ _ _ _ _ fact13 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact645 : ¬(TopologyByExample.CSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact646 : ¬(TopologyByExample.BSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint ℚ)))
theorem fact647 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact648 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic2 _ _ fact647 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact649 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic2 _ _ fact648 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact650 : SigmaCompactSpace ℚ :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact651 : ¬(BaireSpace ℚ) :=
  propLogic42 _ _ _ _ _ fact649 fact650 fact1 fact13 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact652 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic110 _ _ _ _ _ _ _ _ _ _ fact651 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact653 : TopologyByExample.CoherentSpace (OnePoint ℚ) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact654 : CompactSpace (OnePoint ℚ) :=
  propLogic9 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact655 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact656 : ¬(CompletelyRegularSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ fact2 fact5 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (ℚ)))
theorem fact657 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic111 _ _ _ _ fact17 («conditional_rule.one-point-compactification-core-compact» (X := (ℚ)))
theorem fact658 : Countable (OnePoint ℚ) := TopologyByExample.OpcRationals.countable
theorem fact659 : T1Space (OnePoint ℚ) :=
  propLogic11 _ _ fact2 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact660 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic12 _ _ fact659 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact661 : ¬(Finite (OnePoint ℚ)) :=
  propLogic6 _ _ fact23 («conditional_rule.one-point-compactification-finite» (X := (ℚ)))
theorem fact662 : TopologyByExample.KCSpace (OnePoint ℚ) :=
  propLogic121 _ _ _ _ _ _ _ _ _ _ fact1 fact3 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact663 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact664 : ¬(TopologicalSpace.NoetherianSpace (OnePoint ℚ)) :=
  propLogic7 _ _ fact663 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (ℚ)))
theorem fact665 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic12 _ _ fact659 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact666 : ¬(TopologyByExample.ScottTopologySpace (OnePoint ℚ)) :=
  propLogic29 _ _ _ fact665 fact643 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (OnePoint ℚ)))
theorem fact667 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic0 _ _ fact642 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact668 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic122 _ _ _ _ _ _ _ _ _ _ fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact669 : T0Space (OnePoint ℚ) :=
  propLogic11 _ _ fact32 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact670 : ¬(T2Space (OnePoint ℚ)) :=
  propLogic112 _ _ _ fact5 («conditional_rule.one-point-compactification-t2» (X := (ℚ)))
theorem fact671 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact1 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact672 : ¬(ZeroDimensionalSpace (OnePoint ℚ)) :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint ℚ)))
theorem fact673 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h1207 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1208 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1207
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1208
  (by
    let X := ℝ
    let h_continuum := h1207
    let h_uncountable := h1208
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact674 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact673 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact675 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact674 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact676 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact677 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact676 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact679 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact678 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact680 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic37 _ _ _ fact677 fact679 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact681 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact680 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact682 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact681 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
theorem fact683 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact684 : BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact683 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
theorem fact685 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact680 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
theorem fact686 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact687 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact686 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact688 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact687 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
theorem fact689 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact686 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact690 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact689 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact691 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact689 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact692 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact691 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact693 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact692 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact694 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h1243 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1244 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1243
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1244
  (by
    let X := ℝ
    let h_continuum := h1243
    let h_uncountable := h1244
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact695 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h1246 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1247 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1246
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1247
  have h1248 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1246
    let h_uncountable := h1247
    exact (inferInstance))
  let : Infinite ℝ := h1248
  (by
    let X := ℝ
    let h_continuum := h1246
    let h_uncountable := h1247
    let h_infinite := h1248
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact696 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic38 _ _ _ _ fact676 fact694 fact695 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact697 : ¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact696 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
theorem fact698 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact677 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
theorem fact699 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact673 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact700 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact699 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact701 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact700 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
theorem fact702 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact673 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition703 : Nonempty (CofiniteTopology ℝ) := by
  have h1263 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1264 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1263
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1264
  have h1265 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1263
    let h_uncountable := h1264
    exact (inferInstance))
  let : Infinite ℝ := h1265
  have h1262 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1263
    let h_uncountable := h1264
    let h_infinite := h1265
    exact (inferInstance))
  exact h1262
theorem fact704 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1266 : Nonempty (CofiniteTopology ℝ) := condition703
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
theorem fact705 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact691 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact706 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact676 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact707 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic29 _ _ _ fact706 fact674 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact707 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
theorem fact709 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact699 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact710 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact679 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
theorem fact711 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact706 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
theorem fact712 : T0Space (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact676 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact713 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic23 _ _ fact712 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact714 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1287 : Nonempty (CofiniteTopology ℝ) := condition703
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact715 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1290 : Nonempty (CofiniteTopology ℝ) := condition703
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact716 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic20 _ _ fact678 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact717 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1295 : Nonempty (CofiniteTopology ℝ) := condition703
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact718 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact719 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact720 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact721 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact720 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact722 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact719 fact721 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact723 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact718 fact722 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact724 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact723 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact725 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact726 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact727 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact726 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact728 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact727 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact729 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact728 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact730 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact731 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact730 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact732 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact733 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact734 : FirstCountableTopology Bool :=
  propLogic12 _ _ fact733 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact735 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact731 fact734 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact736 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact737 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic12 _ _ fact736 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact738 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact739 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact738 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact740 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact737 fact739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact741 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact735 fact740 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact742 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact741 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact743 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact730 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact744 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact745 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact746 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact744 fact745 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact747 : Finite Bool :=
  have h1343 : Finite Bool := inferInstance
  let : Finite Bool := h1343
  (by
    let X := Bool
    let h_finite := h1343
    exact (inferInstance))
theorem fact748 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic2 _ _ fact747 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact749 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact746 fact748 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact750 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact751 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact752 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact750 fact751 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact753 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact749 fact752 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact754 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact753 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact755 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1356 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1356
  have h1357 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1356
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1357
  have h1358 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1356
    let h_nontrivial := h1357
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1358
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1356
    let h_nontrivial := h1357
    let h_nonempty := h1358
    exact (inferInstance))
theorem fact756 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact755 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact757 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1361 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1361
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1361
    exact (not_countable))
theorem fact758 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact756 fact757 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact759 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic77 _ _ _ fact758 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact760 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic24 _ _ _ fact759 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact761 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact760 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact762 : PreirreducibleSpace TopologyByExample.RealScottSpace := TopologyByExample.RealScottSpace.preirreducibleSpace
theorem fact763 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact764 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ _ fact762 fact763 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.RealScottSpace)))
theorem fact765 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact764 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact766 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact765 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact767 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact766 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact768 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact745 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact769 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact770 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact769 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact771 : T0Space Bool :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact772 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact768 fact771 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact773 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact774 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact775 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact773 fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact776 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact772 fact775 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact777 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact776 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact778 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic41 _ _ _ fact773 fact726 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact779 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact778 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact780 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact779 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact781 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact780 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition782 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1403 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1403
  have h1404 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1403
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1404
  have h1402 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1403
    let h_infinite := h1404
    exact (inferInstance))
  exact h1402
theorem fact783 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1401 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h1405 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic78 _ _ _ _ _ fact342 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact784 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic33 _ _ _ fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact785 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic18 _ _ _ fact784 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact786 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic20 _ _ fact785 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact787 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact788 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ _ fact726 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact789 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic20 _ _ fact788 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact790 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact791 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact792 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact793 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact792 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact794 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact790 fact793 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact795 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact739 fact794 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact796 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic61 _ _ _ fact737 fact795 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact797 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic23 _ _ fact796 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact798 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact353 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact799 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact798 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact800 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact801 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic14 _ _ _ fact799 fact800 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact802 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact803 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact804 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact802 fact803 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact805 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact804 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact806 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact805 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact807 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact792 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact808 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact807 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact809 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact808 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact810 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact806 fact809 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact811 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact812 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact811 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact813 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact812 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact814 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact815 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact813 fact814 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact816 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact815 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact817 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic79 _ _ _ _ _ fact801 fact810 fact816 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact818 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact751 fact817 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact819 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic61 _ _ _ fact750 fact818 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact820 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic23 _ _ fact819 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact821 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact822 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1481 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1481
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1481
    exact (not_countable))
theorem fact823 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact821 fact822 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact824 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1483 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  propLogic7 _ _ fact823 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact825 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic33 _ _ _ fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact826 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic18 _ _ _ fact825 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact827 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic20 _ _ fact826 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact828 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ _ fact764 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact829 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic20 _ _ fact828 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact830 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact821 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact831 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact390 fact830 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact832 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic30 _ _ _ fact774 fact831 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact833 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic61 _ _ _ fact773 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact834 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic23 _ _ fact833 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact835 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))) :=
  propLogic24 _ _ _ fact778 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))
theorem fact836 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))))) :=
  propLogic20 _ _ fact835 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))))
theorem fact837 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact838 : T2Space ℝ :=
  propLogic2 _ _ fact837 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact839 : T1Space ℝ :=
  propLogic12 _ _ fact838 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact840 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact841 : PreconnectedSpace ℝ :=
  propLogic12 _ _ fact840 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact842 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition843 : Nonempty ℝ := by
  have h1516 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1516
theorem fact844 : ¬(Subsingleton ℝ) :=
  have _h1517 : Nonempty ℝ := condition843
  propLogic0 _ _ fact842 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact845 : ¬(DiscreteTopology ℝ) :=
  propLogic87 _ _ _ fact841 fact844 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact846 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic40 _ _ _ fact839 fact845 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact847 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h1521 : Nonempty ℝ := condition843
  have _h1522 : Nonempty ℝ := condition843
  propLogic93 _ _ fact846 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact848 : TopologyByExample.KCSpace ℝ :=
  propLogic12 _ _ fact838 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact849 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact850 : ¬(IndiscreteTopology ℝ) :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact851 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic17 _ _ _ fact841 fact850 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact852 : ¬(PrespectralSpace ℝ) :=
  propLogic51 _ _ _ fact848 fact851 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact853 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact852 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact854 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h1535 : Nonempty ℝ := condition843
  have _h1536 : Nonempty ℝ := condition843
  propLogic93 _ _ fact853 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact855 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact856 : BaireSpace ℝ :=
  propLogic12 _ _ fact855 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact857 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact858 : LocallyCompactSpace ℝ :=
  propLogic14 _ _ _ fact841 fact857 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact859 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic2 _ _ fact848 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact860 : BaireSpace (ℝ × ℝ) :=
  have _h1545 : Nonempty ℝ := condition843
  have _h1546 : Nonempty ℝ := condition843
  propLogic89 _ _ _ _ _ fact856 fact858 fact859 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact861 : TopologyByExample.TDSpace ℝ :=
  propLogic12 _ _ fact839 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact862 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic29 _ _ _ fact861 fact846 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact863 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h1553 : Nonempty ℝ := condition843
  have _h1554 : Nonempty ℝ := condition843
  propLogic93 _ _ fact862 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact864 : T2Space (ℝ × ℝ) :=
  propLogic90 _ _ fact838 fact838 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact865 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic12 _ _ fact864 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact866 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic12 _ _ fact865 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact867 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1563 : Nonempty ℝ := condition843
  have _h1564 : Nonempty ℝ := condition843
  propLogic93 _ _ fact849 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact868 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h1567 : Nonempty ℝ := condition843
  have _h1568 : Nonempty ℝ := condition843
  propLogic93 _ _ fact852 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact869 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic12 _ _ fact858 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact870 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact869 fact869 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact871 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact872 : ¬(Countable ℝ) :=
  propLogic87 _ _ _ fact871 fact844 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact873 : ¬(Countable (ℝ × ℝ)) :=
  have _h1577 : Nonempty ℝ := condition843
  have _h1578 : Nonempty ℝ := condition843
  propLogic93 _ _ fact872 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact874 : TopologyByExample.DSpace ℝ :=
  propLogic12 _ _ fact839 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact875 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact874 fact874 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact876 : ¬(Finite ℝ) :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact877 : ¬(Finite (ℝ × ℝ)) :=
  have _h1587 : Nonempty ℝ := condition843
  have _h1588 : Nonempty ℝ := condition843
  propLogic93 _ _ fact876 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact878 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact857 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact879 : FirstCountableTopology ℝ :=
  propLogic12 _ _ fact878 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact880 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic90 _ _ fact879 fact879 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact881 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact858 fact858 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact882 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic0 _ _ fact849 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact883 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h1601 : Nonempty ℝ := condition843
  have _h1602 : Nonempty ℝ := condition843
  propLogic93 _ _ fact882 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact884 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic29 _ _ _ fact861 fact846 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact885 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h1607 : Nonempty ℝ := condition843
  have _h1608 : Nonempty ℝ := condition843
  propLogic101 _ _ _ fact884 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact886 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic90 _ _ fact878 fact878 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact887 : TopologyByExample.SoberSpace ℝ :=
  propLogic12 _ _ fact838 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact888 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact887 fact887 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact889 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact861 fact861 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact890 : T0Space ℝ :=
  propLogic12 _ _ fact839 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact891 : T0Space (ℝ × ℝ) :=
  propLogic90 _ _ fact890 fact890 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact892 : T1Space (ℝ × ℝ) :=
  propLogic90 _ _ fact839 fact839 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact893 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact859 fact859 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact894 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1627 : Nonempty ℝ := condition843
  have _h1628 : Nonempty ℝ := condition843
  propLogic93 _ _ fact851 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact895 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact896 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact897 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact896 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact898 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic40 _ _ _ fact895 fact897 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition899 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1636 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1637 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1636
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1637
  have h1635 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1636
    let h_nonempty := h1637
    exact (inferInstance))
  exact h1635
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition900 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1639 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1639
theorem fact901 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1638 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1640 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact898 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact902 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact903 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact902 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact904 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1645 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1646 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact903 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact905 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1650 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1650
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact906 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact907 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact908 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact909 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact908 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact910 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1655 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1656 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic66 _ _ _ _ _ _ _ fact905 fact907 fact909 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact911 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1659 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1660 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact902 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact912 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact913 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1663 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1664 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic68 _ _ _ _ _ fact912 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact914 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1668 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1668
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact915 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact916 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact914 fact915 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact917 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact918 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact917 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact919 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact918 fact906 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact920 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact921 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact922 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact921 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact923 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact907 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact924 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact922 fact923 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact925 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact926 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1684 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact925 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact927 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact928 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1688 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1689 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact927 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact929 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact925 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact930 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1694 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1695 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact929 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact931 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact932 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact933 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact932 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact934 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact931 fact933 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact935 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact912 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact936 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1706 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1707 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic69 _ _ _ fact935 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact937 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact921 fact907 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact938 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact939 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1712 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1713 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact938 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact940 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact941 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1716 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1717 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic70 _ _ _ _ _ fact940 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact942 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1722 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1722
  have h1723 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1722
    let h_countable_bounded := h1723
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact943 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact942 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact944 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1725 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic7 _ _ fact943 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact945 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact946 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic41 _ _ _ fact945 fact927 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact947 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact948 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1733 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1734 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact947 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact949 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic36 _ _ _ fact945 fact920 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact950 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact951 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact949 fact950 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact952 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact953 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact945 fact952 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact954 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact927 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact955 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1749 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1750 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact954 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact956 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact935 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact957 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1755 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1756 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact956 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact958 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1759 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1760 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic35 _ _ _ _ _ fact946 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact959 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1763 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1764 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact896 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact960 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact961 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact962 : TopologyByExample.ScatteredSpace TopologyByExample.NonCoherentAlexandrovSpace := TopologyByExample.ScatteredGaps.alex
theorem fact963 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact964 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic63 _ _ _ fact962 fact963 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact965 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact964 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition966 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1774
theorem fact967 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1773 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic66 _ _ _ _ _ _ _ fact905 fact961 fact965 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact968 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact969 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact968 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact970 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact971 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact972 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact969 fact971 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact973 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact974 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1788 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1789 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic68 _ _ _ _ _ fact973 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact975 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact976 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact914 fact975 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact977 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic12 _ _ fact961 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact978 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact922 fact977 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact979 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact942 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact980 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1800 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1801 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact979 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact981 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1804 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1805 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact927 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact982 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact983 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact982 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact984 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1810 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1811 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact983 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact985 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact960 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact986 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact931 fact985 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact987 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact946 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact988 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1820 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1821 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic65 _ _ _ fact987 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact989 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact921 fact961 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact990 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic0 _ _ fact973 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact991 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1828 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1829 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic34 _ _ _ fact990 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact992 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1832 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic35 _ _ _ _ _ fact982 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact993 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1836 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic7 _ _ fact943 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact994 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1839 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1840 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact947 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact995 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact945 fact963 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact996 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1845 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1846 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact954 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact997 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact954 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact998 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1851 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1852 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact997 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact999 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1855 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1856 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic35 _ _ _ _ _ fact946 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1000 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact920 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1001 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact1000 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1002 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact914 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1003 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact1002 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1004 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic67 _ _ _ _ fact1001 fact1003 fact943 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-lindelof-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1005 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1869 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1870 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1004 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1006 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1007 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1008 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1876 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1876
theorem fact1009 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1875 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic34 _ _ _ fact1007 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1010 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1011 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1010 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1012 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1882 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1883 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic34 _ _ _ fact1011 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1013 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact1014 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1013 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1015 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact1014 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1016 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact1017 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact1016 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1018 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1892 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1893 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic66 _ _ _ _ _ _ _ fact905 fact1015 fact1017 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1019 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1896 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1897 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic34 _ _ _ fact1010 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1020 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact917 fact1013 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1021 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic12 _ _ fact1020 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact1022 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1013 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1023 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact914 fact1022 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1024 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact918 fact1014 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1025 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1015 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1026 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact922 fact1025 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1027 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1914 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1915 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact979 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1028 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1918 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1919 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact927 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1029 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1922 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1923 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact983 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1030 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1926 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  propLogic7 _ _ fact1006 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1031 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1929 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1930 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic65 _ _ _ fact987 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1032 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact921 fact1015 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1033 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1935 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1936 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic35 _ _ _ _ _ fact982 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1034 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1939 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic7 _ _ fact943 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1035 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1942 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1943 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact947 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1036 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1037 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1946 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1947 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic34 _ _ _ fact1036 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1038 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1039 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact945 fact1038 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1040 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1952 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1953 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact954 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1041 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1956 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1957 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact997 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1042 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1960 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1961 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic35 _ _ _ _ _ fact946 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1043 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1964 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1965 : Nonempty TopologyByExample.SpecRealSpace := condition1008
  propLogic32 _ _ _ fact1004 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1044 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1045 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic44 _ _ _ fact774 fact1044 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1046 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h1971 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h1971
theorem fact1047 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1970 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1972 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic34 _ _ _ fact1045 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1048 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1049 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact1048 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1050 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1977 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1978 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic34 _ _ _ fact1049 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1051 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact720 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1052 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1051 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1053 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact1054 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1053 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1055 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h1987 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1988 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic66 _ _ _ _ _ _ _ fact905 fact1052 fact1054 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1056 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1991 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h1992 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic34 _ _ _ fact1048 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1057 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact917 fact720 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1058 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic12 _ _ fact1057 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1059 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact720 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1060 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact914 fact1059 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1061 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact918 fact1051 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1062 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact1052 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1063 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact922 fact1062 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1064 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2009 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h2010 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic32 _ _ _ fact927 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1065 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact931 fact739 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1066 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact921 fact1052 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2017 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h2018 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic35 _ _ _ _ _ fact982 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1068 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2021 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h2022 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic32 _ _ _ fact947 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1069 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2025 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h2026 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic34 _ _ _ fact1044 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1070 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ _ fact945 fact774 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1071 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h2031 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h2032 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition1046
  propLogic35 _ _ _ _ _ fact946 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1072 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h2038 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2038
  (by
    let X := ℕ
    let h_infinite := h2038
    exact (inferInstance))
theorem fact1073 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2040 : Countable ℕ := inferInstance
  let : Countable ℕ := h2040
  have h2041 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2041
  (by
    let X := ℕ
    let h_countable := h2040
    let h_infinite := h2041
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1074 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact1072 fact1073 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1075 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1074 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1076 : Nonempty (CofiniteTopology ℕ) := by
  have h2045 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2045
  have h2044 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2045
    exact (inferInstance))
  exact h2044
theorem fact1077 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2046 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2047 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1075 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1078 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1079 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact1080 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact1081 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1080 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1082 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact1079 fact1081 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1083 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1082 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact1084 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2059 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2060 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1083 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1085 : Countable (CofiniteTopology ℕ) :=
  have h2066 : Countable ℕ := inferInstance
  let : Countable ℕ := h2066
  (by
    let X := ℕ
    let h_countable := h2066
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1086 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2068 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2068
  (by
    let X := ℕ
    let h_infinite := h2068
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1087 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic58 _ _ _ _ fact1085 fact1078 fact1086 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact1088 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h2070 : Nonempty (CofiniteTopology ℕ) := condition1076
  propLogic1 _ _ fact1087 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact1089 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2072 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2073 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic64 _ _ _ _ _ _ _ fact1088 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1090 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2076 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2077 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1082 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1091 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2080 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2081 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic68 _ _ _ _ _ fact973 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1092 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1093 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1092 fact975 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1094 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact1095 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1094 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact1096 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact1095 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact1097 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1096 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact1098 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1097 fact977 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1099 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1100 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1085 fact1099 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1101 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1102 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1079 fact1101 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1103 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact1104 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact1103 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact1105 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1104 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact1106 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2103 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2104 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1105 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1107 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h2109 : Countable ℕ := inferInstance
  let : Countable ℕ := h2109
  (by
    let X := ℕ
    let h_countable := h2109
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact1108 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1107 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1109 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1108 fact985 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1110 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1080 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1111 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2115 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic65 _ _ _ fact1110 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1112 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1096 fact961 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1113 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2121 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2122 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic34 _ _ _ fact990 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1114 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic102 _ _ _ _ fact1095 fact1079 fact1081 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1115 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2127 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2128 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic35 _ _ _ _ _ fact1114 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1116 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic14 _ _ _ fact1099 fact985 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1117 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1107 fact1116 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1118 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2135 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2136 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1081 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1119 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact1120 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact962 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1121 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1119 fact1120 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1122 : T0Space (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact1078 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact1123 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1122 fact963 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1124 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact1125 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2149 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2150 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic34 _ _ _ fact1124 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1126 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2154 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2154
  (by
    let X := ℕ
    let h_infinite := h2154
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1127 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2155 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2156 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1126 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1128 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2159 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2160 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic35 _ _ _ _ _ fact1080 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact1130 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2164 : Nonempty (CofiniteTopology ℕ) := condition1076
  propLogic98 _ _ _ _ _ _ fact1092 fact1107 fact1078 fact1086 fact1129 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1131 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2166 : Nonempty (CofiniteTopology ℕ) := condition1076
  have _h2167 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1130 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1132 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2170 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2171 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact898 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1133 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2174 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2175 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact903 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1134 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2178 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic66 _ _ _ _ _ _ _ fact683 fact907 fact909 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1135 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2182 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2183 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact902 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1136 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2186 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2187 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic68 _ _ _ _ _ fact912 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1137 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1138 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1137 fact915 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1139 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact689 fact906 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1140 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact692 fact923 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1141 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2197 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact925 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1142 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact895 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1143 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact677 fact1142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1144 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2205 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2206 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact929 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1145 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2209 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic7 _ _ fact673 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1146 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2212 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic69 _ _ _ fact935 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1147 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact691 fact907 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1148 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2218 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact938 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1149 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2222 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2223 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic70 _ _ _ _ _ fact940 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1150 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2226 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic7 _ _ fact699 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1151 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2229 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact679 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1152 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact706 fact950 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1153 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact712 fact952 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1154 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact676 fact895 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1155 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2239 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2240 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact956 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2243 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2244 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic35 _ _ _ _ _ fact678 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1157 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2247 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h2248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact896 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1158 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic12 _ _ fact321 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1159 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2253 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2253
theorem fact1160 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2254 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2255 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic66 _ _ _ _ _ _ _ fact1158 fact961 fact965 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1161 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1162 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact1161 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1163 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1162 fact971 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1164 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2264 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2265 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic68 _ _ _ _ _ fact973 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1165 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2268 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2269 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact264 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1166 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact1161 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1167 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact970 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1168 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1166 fact1167 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1169 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact274 fact977 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1170 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact280 fact1099 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1171 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1172 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1171 fact1101 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1173 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1174 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2286 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2287 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1173 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1175 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact272 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1176 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1175 fact985 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1177 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1178 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact262 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1179 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1178 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1180 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact1177 fact1179 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1181 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic87 _ _ _ fact1166 fact1180 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1182 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2302 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2303 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic65 _ _ _ fact1181 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1183 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact273 fact961 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1184 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2308 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2309 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact303 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1185 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact1162 fact1171 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1186 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic14 _ _ _ fact971 fact1101 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1187 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic88 _ _ _ _ _ fact1185 fact1186 fact274 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1188 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact280 fact1175 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1189 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1188 fact1116 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1190 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic63 _ _ _ fact321 fact322 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1191 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1190 fact964 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1192 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact322 fact963 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1193 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1194 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact1193 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1195 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact1177 fact1194 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1196 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact321 fact1195 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1197 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2334 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2335 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1196 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1198 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1199 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact1177 fact280 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1200 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic37 _ _ _ fact1199 fact1178 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1201 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact1198 fact1200 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1202 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2344 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2345 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1201 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1203 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact1190 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1204 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1203 fact965 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1205 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2352 : Nonempty TopologyByExample.KhalimskyLine := condition1159
  have _h2353 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1180 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1206 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2356 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2357 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic18 _ _ _ fact36 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1207 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2360 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2361 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic18 _ _ _ fact38 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1208 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2364 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2365 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic18 _ _ _ fact37 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1209 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2368 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2369 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic21 _ _ _ _ _ fact109 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1210 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2372 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2373 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic24 _ _ _ fact114 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1211 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2376 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2377 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic24 _ _ _ fact94 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1212 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact120 fact48 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1213 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2382 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2383 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic24 _ _ _ fact129 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1214 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact104 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1215 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1214 fact51 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1216 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2390 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2391 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic18 _ _ _ fact52 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1217 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2394 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  propLogic7 _ _ fact35 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1218 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2397 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2398 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic24 _ _ _ fact145 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2401 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2402 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic26 _ _ _ _ _ fact55 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1220 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2405 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  propLogic7 _ _ fact56 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1221 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2408 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2409 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic18 _ _ _ fact57 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1222 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact165 fact59 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1223 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2414 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2415 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  propLogic26 _ _ _ _ _ fact53 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1224 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2418 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition97
  have _h2419 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact638 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1225 : Nonempty (OnePoint ℚ) := by
  have h2422 : Nonempty (OnePoint ℚ) := inferInstance
  exact h2422
theorem fact1226 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2423 : Nonempty (OnePoint ℚ) := condition1225
  have _h2424 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact898 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1227 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2427 : Nonempty (OnePoint ℚ) := condition1225
  have _h2428 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact903 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1228 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2431 : Nonempty (OnePoint ℚ) := condition1225
  have _h2432 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic64 _ _ _ _ _ _ _ fact652 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1229 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2435 : Nonempty (OnePoint ℚ) := condition1225
  have _h2436 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact902 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1230 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2439 : Nonempty (OnePoint ℚ) := condition1225
  have _h2440 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic68 _ _ _ _ _ fact912 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1231 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact654 fact915 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1232 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2445 : Nonempty (OnePoint ℚ) := condition1225
  have _h2446 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact655 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1233 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2449 : Nonempty (OnePoint ℚ) := condition1225
  have _h2450 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic32 _ _ _ fact657 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1234 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2453 : Nonempty (OnePoint ℚ) := condition1225
  have _h2454 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact925 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1235 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact660 fact1142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1236 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2459 : Nonempty (OnePoint ℚ) := condition1225
  have _h2460 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact929 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1237 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2463 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic7 _ _ fact642 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1238 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2466 : Nonempty (OnePoint ℚ) := condition1225
  have _h2467 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic69 _ _ _ fact935 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1239 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2470 : Nonempty (OnePoint ℚ) := condition1225
  have _h2471 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic65 _ _ _ fact644 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1240 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2474 : Nonempty (OnePoint ℚ) := condition1225
  have _h2475 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact938 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2478 : Nonempty (OnePoint ℚ) := condition1225
  have _h2479 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic70 _ _ _ _ _ fact940 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1242 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2482 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic7 _ _ fact667 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1243 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact668 fact908 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1244 : TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact665 fact950 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1245 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact669 fact952 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1246 : T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact659 fact895 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1247 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2493 : Nonempty (OnePoint ℚ) := condition1225
  have _h2494 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact956 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1248 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact671 fact909 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1249 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2499 : Nonempty (OnePoint ℚ) := condition1225
  have _h2500 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition900
  propLogic34 _ _ _ fact896 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1250 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2505 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2505
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1251 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact42 fact1250 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1252 : CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1251 fact975 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1253 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1254 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1253 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1255 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact1254 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1256 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact48 fact1255 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1257 : TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1256 fact977 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1258 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1259 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact49 fact1258 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1260 : Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1259 fact1099 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1261 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1262 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1261 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1263 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ _ fact1258 fact1253 fact1262 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1264 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2528 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2529 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2528
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2529
  have h2527 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2528
    let h_nonempty := h2529
    exact (inferInstance))
  exact h2527
theorem fact1265 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2526 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2530 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1264
  propLogic18 _ _ _ fact1263 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1266 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2533 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2533
  have h2534 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1264
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2534
  have h2532 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2532
theorem fact1267 : ¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2535 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1266
  have _h2536 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1265 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1268 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1262 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1269 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ _ fact1253 fact1268 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1270 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2544 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2545 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1264
  propLogic18 _ _ _ fact1269 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1271 : ¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2547 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1266
  have _h2548 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic32 _ _ _ fact1270 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1272 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1273 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic22 _ _ _ fact59 fact1272 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1274 : T0Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1273 fact963 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1275 : ¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2556 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1266
  have _h2557 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition966
  propLogic34 _ _ _ fact1124 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1276 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2560 : Nonempty TopologyByExample.Telophase := condition177
  have _h2561 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic83 _ _ _ _ _ _ _ fact157 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1277 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2564 : Nonempty TopologyByExample.Telophase := condition177
  have _h2565 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic81 _ _ _ fact636 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1278 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic22 _ _ _ fact198 fact122 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1279 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2570 : Nonempty TopologyByExample.Telophase := condition177
  have _h2571 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact638 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1280 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2574 : Nonempty TopologyByExample.Telophase := condition177
  have _h2575 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact639 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1281 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2578 : Nonempty TopologyByExample.Telophase := condition177
  have _h2579 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic18 _ _ _ fact641 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1282 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2582 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2582
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1283 : Nonempty ℚ := by
  have h2584 : Nonempty ℚ := inferInstance
  exact h2584
theorem fact1284 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2583 : Nonempty TopologyByExample.TwoLimitSequence := condition1282
  have _h2585 : Nonempty ℚ := condition1283
  propLogic72 _ _ _ _ _ _ _ fact651 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1285 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact1286 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2588 : Nonempty TopologyByExample.TwoLimitSequence := condition1282
  have _h2589 : Nonempty ℚ := condition1283
  propLogic78 _ _ _ _ _ fact1285 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1287 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1288 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1289 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic22 _ _ _ fact1287 fact1288 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1290 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1289 fact19 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1291 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1292 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1293 : TopologyByExample.DSpace ℚ :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1294 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1292 fact1293 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1295 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1296 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2604 : Nonempty TopologyByExample.TwoLimitSequence := condition1282
  have _h2605 : Nonempty ℚ := condition1283
  propLogic65 _ _ _ fact1295 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1297 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact1298 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1297 fact16 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1299 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1300 : TopologyByExample.TDSpace ℚ :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1301 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1299 fact1300 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1302 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1291 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1303 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1302 fact32 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1304 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1291 fact2 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1305 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1306 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2622 : Nonempty TopologyByExample.TwoLimitSequence := condition1282
  have _h2623 : Nonempty ℚ := condition1283
  propLogic32 _ _ _ fact1305 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1307 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1297 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1308 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic2 _ _ fact26 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1309 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic3 _ _ _ fact1307 fact1308 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1310 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1305 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1311 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic48 _ _ _ fact1302 fact1310 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1312 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2636 : Nonempty TopologyByExample.TwoLimitSequence := condition1282
  have _h2637 : Nonempty ℚ := condition1283
  propLogic32 _ _ _ fact1311 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1313 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2641 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2642 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic32 _ _ _ fact36 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1314 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1313 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1315 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2647 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2648 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic32 _ _ _ fact38 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1316 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1315 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1317 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2653 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2654 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic32 _ _ _ fact37 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1318 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1317 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1319 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact1320 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact40 fact254 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1321 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic12 _ _ fact1320 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1322 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1319 fact1321 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1323 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2665 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h2665
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact1324 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact42 fact348 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1325 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1323 fact1324 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1326 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1327 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1326 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1328 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact1327 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1329 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact48 fact271 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1330 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1328 fact1329 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1331 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1332 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h2682 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h2682
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h2682
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact1333 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic39 _ _ _ _ fact1331 fact1326 fact1332 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1334 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact49 fact279 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1335 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1333 fact1334 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1336 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact1337 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1336 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1338 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h2692 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2692
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1339 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact1331 fact1338 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1340 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1339 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1341 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2697 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic7 _ _ fact35 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1342 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1341 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1343 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact47 fact270 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1344 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1327 fact1343 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1345 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact1346 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1345 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1347 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact1348 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1347 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1349 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2710 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic7 _ _ fact56 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1350 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1349 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic41 _ _ _ fact1331 fact1336 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1352 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1351 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact1353 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1352 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1354 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2721 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition244
  have _h2722 : Nonempty TopologyByExample.NatTopScottSpace := condition296
  propLogic34 _ _ _ fact240 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1355 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic18 _ _ _ fact1354 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1356 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact59 fact239 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1357 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic61 _ _ _ fact1331 fact1356 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1358 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact1351 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact1359 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact1360 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1092 fact915 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1361 : CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1359 fact1360 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1362 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact1363 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact1359 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1364 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ _ fact1362 fact1363 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact1365 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ _ fact1364 fact1363 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1366 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact1365 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact1367 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1097 fact923 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1368 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1366 fact1367 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1369 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact1370 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact1369 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1371 : ¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact1370 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1372 : T1Space TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact1362 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact1373 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact1372 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact1374 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1079 fact1142 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1375 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1373 fact1374 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1376 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact1377 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1108 fact933 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1378 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1376 fact1377 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1379 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact1369 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact1380 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact1379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1381 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact1372 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact1382 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1119 fact950 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1383 : TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1381 fact1382 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1384 : T0Space TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact1372 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact1385 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1122 fact952 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1386 : T0Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1384 fact1385 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1387 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1078 fact895 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1388 : T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact1372 fact1387 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1389 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact157 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1390 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1162 fact633 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1391 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact256 fact634 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1392 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1393 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1166 fact635 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1394 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact274 fact123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1395 : Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact280 fact152 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1396 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact132 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1397 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1173 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1398 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1175 fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1399 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1181 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1400 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact273 fact122 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1401 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact303 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1402 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1185 fact637 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1403 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1188 fact153 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1404 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact158 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1405 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact322 fact161 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1406 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1196 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1407 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1408 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact170 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1409 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1180 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1410 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact1045 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1411 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact1049 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1412 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1413 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1158 fact1412 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1414 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact1048 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1415 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact264 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1416 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1166 fact1051 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1417 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact274 fact1062 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1418 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact1173 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1419 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1175 fact739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1420 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact1181 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1421 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact273 fact1052 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact303 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1423 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1185 fact751 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1424 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1188 fact738 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1425 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact1044 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1426 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact322 fact774 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1427 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact1196 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1428 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact1201 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1429 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact1180 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1430 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1431 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2867 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2866 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1430 h2867
    exact h2866
theorem fact1432 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact1431 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact1433 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1434 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact1431 fact1433 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1435 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact1434 fact1433 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1436 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact1435 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1437 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic55 _ _ _ _ fact1432 fact1436 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1438 : TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1437 fact124 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1439 : ¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact133 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1440 : T1Space TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact1431 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1441 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ fact1440 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1442 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact1441 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1443 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1442 fact163 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1444 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
theorem fact1445 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_hfpp
theorem fact1446 : T0Space TopologyByExample.OpenLongRay :=
  propLogic31 _ _ _ fact1444 fact1445 (fun _ _ ↦ «conditional_rule.homogeneous-hfpp-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1447 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ fact1446 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1448 : T0Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1447 fact166 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1449 : ¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact1224 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1450 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1451 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2900 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h2899 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1450 h2900
    exact h2899
theorem fact1452 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1453 : RegularSpace TopologyByExample.LongRay :=
  propLogic3 _ _ _ fact1451 fact1452 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1454 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ _ fact1453 fact1452 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact1455 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact1454 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact1456 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1455 fact200 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1457 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1458 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact1457 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1459 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1458 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1460 : ¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1459 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1461 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact208 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1462 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact1463 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1462 fact215 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1464 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact1458 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1465 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1464 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1466 : T1Space TopologyByExample.LongRay :=
  propLogic12 _ _ fact1451 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1467 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact1466 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact1468 : TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1467 fact229 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1469 : T0Space TopologyByExample.LongRay :=
  propLogic12 _ _ fact1466 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1470 : T0Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1469 fact232 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1471 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact1279 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1472 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact1473 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1472 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact1474 : BaireSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1473 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact1475 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1476 : BaireSpace TopologyByExample.ArensFort :=
  propLogic12 _ _ fact1475 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1477 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic10 _ _ fact1476 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1478 : BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1474 fact1477 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1479 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact1480 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1479 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact1481 : TopologyByExample.KCSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1480 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MetricFan)))
theorem fact1482 : TopologyByExample.CoherentSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1481 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MetricFan)))
theorem fact1483 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1484 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact1483 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1485 : TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1482 fact1484 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1486 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact1487 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact1486 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact1488 : ¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic24 _ _ _ fact1487 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1489 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact1490 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact1491 : Countable (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ fact1490 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ArensFort)))
theorem fact1492 : Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1489 fact1491 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1493 : T1Space TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1480 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact1494 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1493 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact1495 : T1Space TopologyByExample.ArensFort :=
  propLogic12 _ _ fact1483 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1496 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ fact1495 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1497 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic12 _ _ fact1496 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1498 : TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1494 fact1497 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1499 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1500 : ¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic18 _ _ _ fact1499 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1501 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1473 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact1502 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic12 _ _ fact1496 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1503 : TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1501 fact1502 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1504 : T0Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1473 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact1505 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact1475 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1506 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ fact1505 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1507 : T0Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1504 fact1506 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1508 : T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1493 fact1496 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1509 : TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1481 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MetricFan)))
theorem fact1510 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact1483 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1511 : TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic61 _ _ _ fact1509 fact1510 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1512 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact157 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1513 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1512 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1514 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact633 fact1163 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1515 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact269 fact1514 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1516 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1164 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1517 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1516 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1518 : ¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1165 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1519 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1518 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1520 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact123 fact1169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1521 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact271 fact1520 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1522 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact152 fact1170 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1523 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact279 fact1522 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1524 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic31 _ _ _ fact279 fact269 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1525 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact1524 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1526 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact140 fact1176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1527 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact1525 fact1526 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1528 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact122 fact1183 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1529 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact270 fact1528 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1530 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact1531 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact269 fact1530 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1532 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact637 fact1187 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1533 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact1531 fact1532 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1534 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact153 fact1189 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1535 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact1524 fact1534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1536 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact161 fact1192 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1537 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact239 fact1536 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1538 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1539 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic12 _ _ fact389 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1540 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact807 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact1541 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1540 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact1542 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h3053 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3054 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic66 _ _ _ _ _ _ _ fact1539 fact815 fact1541 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1543 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1538 fact1542 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1544 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic18 _ _ _ fact783 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1545 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h3063 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3063
  have h3064 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3063
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3064
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3063
    let h_infinite := h3064
    exact (Infinite.not_finite))
theorem fact1546 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic51 _ _ _ fact791 fact1545 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1547 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3066 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3067 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic34 _ _ _ fact1546 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1548 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic18 _ _ _ fact1547 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1549 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1550 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1549 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1551 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact798 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1552 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact803 fact815 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact1553 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1551 fact1552 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1554 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1550 fact1553 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1555 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1556 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1555 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1557 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1556 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1558 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact355 fact816 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1559 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1557 fact1558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1560 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3090 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3091 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic34 _ _ _ fact822 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1561 : ¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic18 _ _ _ fact1560 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1562 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1563 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1564 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1565 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1564 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1566 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1555 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1567 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1566 fact794 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1568 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic29 _ _ _ fact1549 fact1564 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1569 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1570 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact354 fact815 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1571 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1556 fact1570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1572 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact1546 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1573 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3114 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3115 : Nonempty (WithDiscreteTopology ℝ) := condition782
  propLogic34 _ _ _ fact1572 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1574 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic18 _ _ _ fact1573 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1575 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1576 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1575 fact817 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1577 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic18 _ _ _ fact824 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1578 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1579 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic41 _ _ _ fact1578 fact1562 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1580 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1579 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1581 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1580 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1582 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic61 _ _ _ fact1578 fact831 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1583 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1584 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1585 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1583 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1586 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1587 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1588 : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.ultraconnectedSpace
theorem fact1589 : TopologyByExample.StronglyConnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1588 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1590 : ¬(PreirreducibleSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_preirreducibleSpace
theorem fact1591 : ¬(IndiscreteTopology TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1590 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1592 : ¬(CompletelyRegularSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic44 _ _ _ fact1589 fact1591 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1593 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1592 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1594 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic24 _ _ _ fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1595 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact1596 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact1595 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1597 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h3153 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h3153
theorem fact1598 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3152 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3154 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic18 _ _ _ fact1596 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1599 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1598 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1600 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1555 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1601 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1602 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact798 fact1601 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1603 : TopologyByExample.BSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1600 fact1602 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1604 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact1601 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1605 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact1604 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1606 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1607 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact1604 fact1606 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1608 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact1607 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1609 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h3173 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3174 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic74 _ _ _ _ _ _ _ fact1539 fact1605 fact1608 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1610 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1538 fact1609 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1611 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1600 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1612 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact799 fact1604 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1613 : TopologyByExample.CSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1611 fact1612 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1614 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3185 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3186 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic21 _ _ _ _ _ fact342 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1615 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1614 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1616 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact1601 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1617 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1551 fact1616 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1618 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1550 fact1617 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1619 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic12 _ _ fact1605 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1620 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact355 fact1619 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1621 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1557 fact1620 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1622 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1623 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3205 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  propLogic7 _ _ fact1595 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1624 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1623 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1625 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1568 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1626 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact354 fact1605 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1627 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1556 fact1626 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1628 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact1604 fact1606 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1629 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic82 _ _ _ _ _ fact801 fact1628 fact1619 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1630 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1575 fact1629 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1631 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1580 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1632 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact1633 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3224 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3225 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic18 _ _ _ fact1632 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1634 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1633 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1635 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1636 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact390 fact1635 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1637 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1578 fact1636 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1638 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1583 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1639 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1585 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1640 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1641 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1593 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1642 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3242 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h3243 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic34 _ _ _ fact1596 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1643 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic33 _ _ _ fact1642 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1644 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact968 fact1601 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1645 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact632 fact1644 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1646 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic28 _ _ _ fact157 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1647 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact969 fact1604 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1648 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact633 fact1647 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1649 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1650 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact917 fact1649 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1651 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic12 _ _ fact1650 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1652 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact634 fact1651 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1653 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic12 _ _ fact1649 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1654 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact914 fact1653 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1655 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact193 fact1654 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1656 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact918 fact1616 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1657 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact635 fact1656 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1658 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact922 fact1619 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1659 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact123 fact1658 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1660 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic28 _ _ _ fact132 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1661 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3280 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  propLogic7 _ _ fact1595 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1662 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic33 _ _ _ fact1661 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1663 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact921 fact1605 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1664 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact122 fact1663 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1665 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3289 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h3290 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic35 _ _ _ _ _ fact982 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1666 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic33 _ _ _ fact1665 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1667 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic28 _ _ _ fact158 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1668 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3297 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition899
  have _h3298 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1597
  propLogic34 _ _ _ fact1632 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1669 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic33 _ _ _ fact1668 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1670 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic3 _ _ _ fact945 fact1635 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1671 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic30 _ _ _ fact161 fact1670 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1672 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic28 _ _ _ fact170 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1673 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1674 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact1673 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1675 : T2Space ℕ :=
  propLogic2 _ _ fact1674 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1676 : TopologyByExample.KCSpace ℕ :=
  propLogic12 _ _ fact1675 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact1677 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact1673 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact1678 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1679 : LocallyCompactSpace ℕ :=
  propLogic36 _ _ _ fact1677 fact1678 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact1680 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic12 _ _ fact1679 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact1681 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic55 _ _ _ _ fact1676 fact1680 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact1682 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1681 fact1680 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1683 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1682 fact1255 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1684 : Countable ℕ :=
  have h3330 : Countable ℕ := inferInstance
  let : Countable ℕ := h3330
  (by
    let X := ℕ
    let h_countable := h3330
    exact (inferInstance))
theorem fact1685 : Countable (OnePoint ℕ) :=
  propLogic11 _ _ fact1684 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact1686 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1685 fact1684 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1687 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1686 fact1258 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1688 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ fact1263 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1689 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic34 _ _ _ fact1269 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1690 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic2 _ _ fact1673 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1691 : T0Space ℕ :=
  propLogic2 _ _ fact1690 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1692 : T0Space (OnePoint ℕ) :=
  propLogic11 _ _ fact1691 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact1693 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic106 _ _ _ fact1692 fact1691 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1694 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic60 _ _ _ fact1693 fact1272 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1695 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact870 fact1098 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1696 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact873 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1697 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact875 fact1102 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1698 : FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact880 fact1109 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1699 : SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact886 fact1117 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1700 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact889 fact1121 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1701 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact891 fact1123 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1702 : ¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1125 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1703 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact847 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1704 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact854 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1705 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact863 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1706 : ¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic33 _ _ _ fact1136 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1707 : ¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact867 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1708 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact868 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1709 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact870 fact1140 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1710 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact873 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1711 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact875 fact1143 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1712 : ¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact877 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1713 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic33 _ _ _ fact1145 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1714 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact883 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1715 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic28 _ _ _ fact885 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1716 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic33 _ _ _ fact1150 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1717 : ¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic33 _ _ _ fact1151 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1718 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact889 fact1152 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1719 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic30 _ _ _ fact891 fact1153 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1720 : ¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic33 _ _ _ fact1156 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1721 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact334 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1722 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact245 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1723 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact250 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1724 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact342 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1725 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact347 fact350 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1726 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact355 fact275 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1727 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact359 fact281 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1728 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact285 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1729 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact1730 : ¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact1729 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1731 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact292 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1732 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact354 fact299 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1733 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact376 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1734 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact307 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1735 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact311 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1736 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact315 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1737 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1738 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact58 fact162 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1739 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1737 fact1738 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1740 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact390 fact323 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1741 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1742 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1743 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1742 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1744 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic80 _ _ _ _ fact359 fact1741 fact1743 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1745 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact1744 («conditional_rule.sum-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1746 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact329 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1747 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1412 fact1538 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1748 : BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact1539 fact1747 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1749 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1048 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1750 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic18 _ _ _ fact1749 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1751 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic24 _ _ _ fact342 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1752 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1549 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1753 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1059 fact1752 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1754 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact347 fact1753 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1755 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1062 fact1557 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1756 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact355 fact1755 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1757 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact1758 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1759 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1757 fact1758 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1760 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact359 fact1759 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1761 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact739 fact1566 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1762 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact790 fact1761 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1763 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1052 fact1556 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1764 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact354 fact1763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1765 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact751 fact1575 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1766 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact801 fact1765 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1767 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic14 _ _ _ fact359 fact790 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1768 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic14 _ _ _ fact1758 fact1566 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1769 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact738 fact1768 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1770 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact1767 fact1769 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1771 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact774 fact1578 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1772 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic61 _ _ _ fact390 fact1771 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1773 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact791 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1774 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1773 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1775 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1774 fact1538 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1776 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
theorem fact1777 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1778 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1777 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1779 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1780 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic14 _ _ _ fact1777 fact1779 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1781 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1780 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1782 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h3510 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h3510
theorem fact1783 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h3509 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3511 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1782
  propLogic66 _ _ _ _ _ _ _ fact1539 fact1778 fact1781 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1784 : BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic30 _ _ _ fact1776 fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1785 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1775 fact1784 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1786 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1546 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1787 : ¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic24 _ _ _ fact1786 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1788 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact816 fact1557 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1789 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1790 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ fact1789 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1791 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic2 _ _ fact1790 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1792 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ fact1791 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1793 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic12 _ _ fact1778 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1794 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact355 fact1793 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1795 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic30 _ _ _ fact1792 fact1794 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1796 : TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1788 fact1795 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1797 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1562 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1798 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic24 _ _ _ fact1797 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1799 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1800 : ¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic28 _ _ _ fact1799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1801 : ¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic18 _ _ _ fact1800 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1802 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact810 fact1575 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1803 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1804 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic14 _ _ _ fact1777 fact1779 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1805 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic88 _ _ _ _ _ fact801 fact1804 fact355 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1806 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic30 _ _ _ fact1803 fact1805 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1807 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1802 fact1806 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1808 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact823 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1809 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic24 _ _ _ fact1808 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1810 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact830 fact1578 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1811 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1812 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1813 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact390 fact1812 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1814 : T0Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic30 _ _ _ fact1811 fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1815 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1810 fact1814 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1816 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1538 fact1783 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1817 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1413 fact1816 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1818 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h3572 : Nonempty TopologyByExample.PosetTwoZeros := condition343
  have _h3573 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1782
  propLogic78 _ _ _ _ _ fact342 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1819 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic18 _ _ _ fact1818 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1820 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1819 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1821 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1562 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1822 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1821 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1823 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1824 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic12 _ _ fact1823 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1825 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact790 fact1824 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1826 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1566 fact1825 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1827 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1419 fact1826 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1828 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1575 fact1805 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1829 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1423 fact1828 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1830 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact1767 fact1823 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1831 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1768 fact1830 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1832 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1424 fact1831 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1833 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1580 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1834 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1833 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1835 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1578 fact1813 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1836 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic60 _ _ _ fact1426 fact1835 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1837 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1579 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1838 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1837 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1839 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic60 _ _ _ fact1683 fact48 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1840 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic60 _ _ _ fact1687 fact49 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1841 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1688 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1842 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1689 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1843 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic60 _ _ _ fact1694 fact59 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1844 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3623 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3624 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact674 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1845 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1844 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1846 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3629 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3630 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact681 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1847 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1846 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1848 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3635 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3636 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact680 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1849 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1848 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1850 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact188 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1851 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact1137 fact193 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1852 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact191 fact1851 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1853 : ¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact174 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1854 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact692 fact123 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1855 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact199 fact1854 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1856 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3653 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3654 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact696 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1857 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1856 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1858 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3659 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3660 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact132 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1859 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1858 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1860 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3665 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3666 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact700 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1861 : ¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1860 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1862 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3671 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic7 _ _ fact673 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1863 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1862 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1864 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact219 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1865 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3678 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3679 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic35 _ _ _ _ _ fact707 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1866 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1865 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1867 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3684 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic7 _ _ fact699 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1868 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1867 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1869 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3689 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3690 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic32 _ _ _ fact679 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1870 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1869 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1871 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact706 fact162 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1872 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact184 fact1871 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1873 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact712 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1874 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact231 fact1873 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1875 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3703 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3704 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic34 _ _ _ fact638 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1876 : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1875 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1877 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h3709 : Nonempty (CofiniteTopology ℝ) := condition703
  have _h3710 : Nonempty TopologyByExample.NatUpperSpace := condition98
  propLogic35 _ _ _ _ _ fact678 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1878 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact1877 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1879 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact1048 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1880 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1164 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1881 : ¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1165 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1882 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact1062 fact1169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1883 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact1757 fact1170 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1884 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact739 fact1176 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1885 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact1052 fact1183 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1886 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact751 fact1187 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1887 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact738 fact1189 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1888 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact774 fact1192 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1889 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ fact1789 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1890 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1891 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact347 fact1890 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1892 : CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic30 _ _ _ fact1889 fact1891 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1893 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact1799 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1894 : ¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic28 _ _ _ fact1893 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1895 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1896 : CountablyCompactSpace Circle :=
  propLogic2 _ _ fact1895 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1897 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1898 : RegularSpace Circle :=
  propLogic2 _ _ fact1897 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1899 : BaireSpace Circle :=
  propLogic3 _ _ _ fact1896 fact1898 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1900 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1901 : LocallyCompactSpace Circle :=
  propLogic31 _ _ _ fact1900 fact1895 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1902 : T2Space Circle :=
  propLogic2 _ _ fact1897 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1903 : TopologyByExample.KCSpace Circle :=
  propLogic12 _ _ fact1902 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1904 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2 _ _ fact1903 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1905 : Nonempty Circle := by
  have h3758 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h3758
theorem fact1906 : BaireSpace (Circle × Circle) :=
  have _h3759 : Nonempty Circle := condition1905
  have _h3760 : Nonempty Circle := condition1905
  propLogic89 _ _ _ _ _ fact1899 fact1901 fact1904 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1907 : T2Space (Circle × Circle) :=
  propLogic90 _ _ fact1902 fact1902 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1908 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic12 _ _ fact1907 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1909 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic12 _ _ fact1908 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1910 : CompactSpace (Circle × Circle) :=
  propLogic90 _ _ fact1895 fact1895 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1911 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic12 _ _ fact1901 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact1912 : TopologyByExample.CoreCompactSpace (Circle × Circle) :=
  propLogic90 _ _ fact1911 fact1911 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1913 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1914 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1913 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1915 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1916 : ¬(Countable Circle) :=
  propLogic92 _ _ _ fact1914 fact1915 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1917 : ¬(Countable (Circle × Circle)) :=
  have _h3779 : Nonempty Circle := condition1905
  have _h3780 : Nonempty Circle := condition1905
  propLogic93 _ _ fact1916 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1918 : T1Space Circle :=
  propLogic12 _ _ fact1902 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1919 : TopologyByExample.DSpace Circle :=
  propLogic12 _ _ fact1918 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1920 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic90 _ _ fact1919 fact1919 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1921 : FirstCountableTopology Circle :=
  propLogic12 _ _ fact1897 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact1922 : FirstCountableTopology (Circle × Circle) :=
  propLogic90 _ _ fact1921 fact1921 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1923 : TopologyByExample.SoberSpace Circle :=
  propLogic12 _ _ fact1902 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact1924 : TopologyByExample.SoberSpace (Circle × Circle) :=
  propLogic90 _ _ fact1923 fact1923 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1925 : TopologyByExample.TDSpace Circle :=
  propLogic12 _ _ fact1918 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1926 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic90 _ _ fact1925 fact1925 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1927 : TopologicalSpace.SeparableSpace Circle :=
  propLogic31 _ _ _ fact1900 fact1895 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1928 : T0Space Circle :=
  propLogic31 _ _ _ fact1927 fact1915 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1929 : T0Space (Circle × Circle) :=
  propLogic90 _ _ fact1928 fact1928 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1930 : T1Space (Circle × Circle) :=
  propLogic90 _ _ fact1918 fact1918 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1931 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic90 _ _ fact1904 fact1904 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
theorem fact1932 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact1933 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1934 : PreirreducibleSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.preirreducibleSpace
theorem fact1935 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic29 _ _ _ fact720 fact1933 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1936 : LocallyConnectedSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact1934 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1937 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact1044 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1938 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact1937 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1939 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic41 _ _ _ fact1936 fact1045 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1940 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact1941 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1940 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1942 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic40 _ _ _ fact1291 fact1941 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1943 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic29 _ _ _ fact1299 fact1942 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1944 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact1943 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1945 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1288 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1946 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1947 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1948 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1947 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1949 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1948 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1950 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1287 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1951 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1285 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1952 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic29 _ _ _ fact1299 fact1942 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1953 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1954 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1955 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1954 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1956 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1957 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1958 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1957 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1959 : ¬(BaireSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic107 _ _ _ _ _ fact1953 fact1955 fact1956 fact1958 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1960 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact1961 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic12 _ _ fact1960 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1962 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1963 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic12 _ _ fact1956 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1964 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1953 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1965 : ¬(TopologyByExample.FunctionallyHausdorffSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic51 _ _ _ fact1964 fact1958 (fun _ _ ↦ «conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1966 : ¬(CompletelyRegularSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic40 _ _ _ fact1963 fact1965 (fun _ _ ↦ «conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1967 : TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic2 _ _ fact1960 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1968 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1969 : ¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic58 _ _ _ _ fact1954 fact1967 fact1968 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1970 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic44 _ _ _ fact1967 fact1969 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1971 : TopologyByExample.DSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic12 _ _ fact1956 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1972 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic0 _ _ fact1968 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1973 : ¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic57 _ _ _ _ fact1953 fact1956 fact1958 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1974 : TopologyByExample.TDSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic12 _ _ fact1956 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1975 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic17 _ _ _ fact1953 fact1958 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared02
