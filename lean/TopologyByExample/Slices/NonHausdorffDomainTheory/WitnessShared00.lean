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
import TopologyByExample.Operators.DuplicateTransfers
import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.Helly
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
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderSourceRepresentatives
import TopologyByExample.Theorems.RightOrderTopologies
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
theorem fact0 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : T1Space (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact0 («conditional_rule.countable-power-t1» (X := (CofiniteTopology ℕ)))
theorem fact2 : T1Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact1 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact3 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h12 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h12
  (by
    let X := ℕ
    let h_infinite := h12
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact4 : ¬(T2Space (ℕ → CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact3 («conditional_rule.countable-power-t2» (X := (CofiniteTopology ℕ)))
theorem fact5 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact4 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact6 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact7 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact8 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic5 _ _ _ fact2 fact7 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact9 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact10 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact11 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact12 : ¬(TopologyByExample.SoberSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact11 («conditional_rule.countable-power-sober» (X := (CofiniteTopology ℕ)))
theorem fact13 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact12 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact14 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic8 _ _ _ fact9 fact13 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact15 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic4 _ _ fact14 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact16 : BaireSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact17 : ¬(TopologyByExample.CoherentSpace (ℕ → CofiniteTopology ℕ)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_cofiniteNat_not_coherent
theorem fact18 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic7 _ _ fact17 («conditional_rule.alexandroff-duplicate-coherent» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact19 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact20 : CompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact19 («conditional_rule.countable-power-compact» (X := (CofiniteTopology ℕ)))
theorem fact21 : CompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact20 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact22 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact23 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact22 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact24 : PrespectralSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic10 _ _ _ fact23 fact19 («conditional_rule.countable-power-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact25 : PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact24 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact26 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic11 _ _ fact23 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact27 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact28 : TopologyByExample.CoreCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic10 _ _ _ fact27 fact19 («conditional_rule.countable-power-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact29 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact28 («conditional_rule.alexandroff-duplicate-core-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact30 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h58 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h58
  (by
    let X := ℕ
    let h_infinite := h58
    exact (inferInstance))
theorem fact31 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact32 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact31 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact33 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact30 fact32 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact34 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → CofiniteTopology ℕ)) :=
  propLogic14 _ _ _ fact33 («conditional_rule.countable-power-not-cds-of-not-td» (X := (CofiniteTopology ℕ)))
theorem fact35 : ¬(Countable (ℕ → CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact34 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact36 : ¬(Countable (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact35 («conditional_rule.alexandroff-duplicate-countable» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact37 : ¬(∀ S : Set (Set (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic15 _ _ fact35 («conditional_rule.alexandroff-duplicate-countable-chain-condition» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact38 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact39 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h73 : Countable ℕ := inferInstance
  let : Countable ℕ := h73
  (by
    let X := ℕ
    let h_countable := h73
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact40 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact39 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact41 : FirstCountableTopology (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact40 («conditional_rule.countable-power-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact42 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic16 _ _ _ fact1 fact41 («conditional_rule.alexandroff-duplicate-first-countable» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact43 : ¬(TopologyByExample.KCSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact17 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact44 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact43 («conditional_rule.alexandroff-duplicate-kc-space» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact45 : LocallyCompactSpace (ℕ → CofiniteTopology ℕ) :=
  propLogic10 _ _ _ fact26 fact19 («conditional_rule.countable-power-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact46 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact45 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact47 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact48 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic17 _ _ _ _ fact25 fact9 fact13 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact49 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact50 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact51 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact52 : T0Space (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact53 : T0Space (ℕ → CofiniteTopology ℕ) :=
  propLogic0 _ _ fact52 («conditional_rule.countable-power-t0» (X := (CofiniteTopology ℕ)))
theorem fact54 : T0Space (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact53 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact55 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic12 _ _ fact5 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact56 : ¬(TopologyByExample.WellFilteredSpace (ℕ → CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact10 («conditional_rule.countable-power-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact57 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact56 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (ℕ → CofiniteTopology ℕ)))
theorem fact58 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))) :=
  propLogic18 _ _ _ fact54 fact55 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate (ℕ → CofiniteTopology ℕ))))
theorem fact59 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact60 : T2Space ℚ :=
  propLogic11 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact61 : T1Space ℚ :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact62 : T1Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic1 _ _ fact61 («conditional_rule.alexandroff-duplicate-t1» (X := (ℚ)))
theorem fact63 : FirstCountableTopology ℚ :=
  propLogic6 _ _ fact59 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact64 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic16 _ _ _ fact61 fact63 («conditional_rule.alexandroff-duplicate-first-countable» (X := (ℚ)))
theorem fact65 : FrechetUrysohnSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic11 _ _ fact64 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact66 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact67 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ fact66 («conditional_rule.alexandroff-duplicate-weakly-locally-compact» (X := (ℚ)))
theorem fact68 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic4 _ _ fact67 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact69 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic19 _ _ _ fact65 fact68 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact70 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic5 _ _ _ fact62 fact69 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact71 : BaireSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (ℚ)))
theorem fact72 : ¬(CompactSpace ℚ) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact73 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ fact72 («conditional_rule.alexandroff-duplicate-compact» (X := (ℚ)))
theorem fact74 : ¬(LocallyCompactSpace ℚ) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact75 : ¬(PrespectralSpace ℚ) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact76 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ fact75 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (ℚ)))
theorem fact77 : TopologyByExample.SoberSpace ℚ :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact78 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic20 _ _ _ fact77 fact74 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact79 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ fact78 («conditional_rule.alexandroff-duplicate-core-compact» (X := (ℚ)))
theorem fact80 : Countable ℚ := inferInstance
theorem fact81 : Countable (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic1 _ _ fact80 («conditional_rule.alexandroff-duplicate-countable» (X := (ℚ)))
theorem fact82 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic12 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact83 : TopologyByExample.KCSpace ℚ :=
  propLogic6 _ _ fact60 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact84 : TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic1 _ _ fact83 («conditional_rule.alexandroff-duplicate-kc-space» (X := (ℚ)))
theorem fact85 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic3 _ _ fact74 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (ℚ)))
theorem fact86 : T2Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic1 _ _ fact60 («conditional_rule.alexandroff-duplicate-t2» (X := (ℚ)))
theorem fact87 : TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic6 _ _ fact86 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact88 : T0Space ℚ :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact89 : T0Space (TopologyByExample.AlexandroffDuplicate (ℚ)) :=
  propLogic1 _ _ fact88 («conditional_rule.alexandroff-duplicate-t0» (X := (ℚ)))
theorem fact90 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_coreCompact
theorem fact91 : ¬(LocallyCompactSpace TopologyByExample.BranchingChains.Point) :=
  propLogic12 _ _ fact90 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact92 : ¬(AlexandrovDiscrete TopologyByExample.BranchingChains.Point) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact93 : ¬(TopologyByExample.CSpace TopologyByExample.BranchingChains.Point) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact94 : ¬(TopologyByExample.BSpace TopologyByExample.BranchingChains.Point) :=
  propLogic4 _ _ fact93 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact95 : ¬(BaireSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_baire
theorem fact96 : TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact97 : ¬(CompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_compact
theorem fact98 : ¬(PrespectralSpace TopologyByExample.BranchingChains.Point) :=
  propLogic4 _ _ fact91 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact99 : Countable TopologyByExample.BranchingChains.Point := inferInstance
theorem fact100 : TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact101 : T0Space TopologyByExample.BranchingChains.Point :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.sober-implies-t0» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact102 : TopologyByExample.WellFilteredSpace TopologyByExample.BranchingChains.Point :=
  propLogic11 _ _ fact100 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact103 : TopologyByExample.DSpace TopologyByExample.BranchingChains.Point :=
  propLogic21 _ _ _ fact101 fact102 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact104 : ¬(Finite TopologyByExample.BranchingChains.Point) :=
  propLogic12 _ _ fact97 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact105 : TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact106 : ¬(FirstCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic22 _ _ _ _ fact99 fact105 fact91 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact107 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.BranchingChains.Point) :=
  propLogic12 _ _ fact97 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact108 : ¬(SecondCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic12 _ _ fact106 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact109 : ¬(TopologyByExample.TDSpace TopologyByExample.BranchingChains.Point) :=
  propLogic19 _ _ _ fact105 fact92 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact110 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact111 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact110 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact112 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic7 _ _ fact111 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact113 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact114 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact110 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact115 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic23 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact116 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact115 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact117 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact116 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact118 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact119 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact115 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact120 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact121 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic1 _ _ fact120 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact122 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact123 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact122 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact124 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact125 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact124 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact126 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact127 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact126 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact128 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact124 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact129 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact130 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact129 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact131 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact110 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition132 : Nonempty TopologyByExample.JohnstoneDcpoSpace := by
  have h224 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  exact h224
theorem fact133 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h225 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition132
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact134 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact125 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact135 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact122 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact136 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact135 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact137 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact138 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact139 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic25 _ _ _ fact137 fact138 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact140 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact114 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact141 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact142 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact143 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact142 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact144 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact145 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact144 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact146 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact147 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace)) :=
  propLogic1 _ _ fact146 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact148 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h246 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition132
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact149 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h249 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition132
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact150 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  propLogic3 _ _ fact141 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact151 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.JohnstoneDcpoSpace))) :=
  have _h254 : Nonempty TopologyByExample.JohnstoneDcpoSpace := condition132
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact152 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact153 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact154 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition155 : Nonempty TopologyByExample.Telophase := by
  have h262 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition156 : Nonempty TopologyByExample.NatUpperSpace := by
  have h264 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h264
theorem fact157 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h263 : Nonempty TopologyByExample.Telophase := condition155
  have _h265 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact154 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact158 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic15 _ _ fact157 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact159 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h270 : Nonempty TopologyByExample.Telophase := condition155
  have _h271 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact153 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact160 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact159 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact161 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact162 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact163 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact164 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic27 _ _ _ fact163 fact154 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact165 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h282 : Nonempty TopologyByExample.Telophase := condition155
  have _h283 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact164 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact166 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact165 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact167 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact168 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h288 : Nonempty TopologyByExample.Telophase := condition155
  have _h289 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic28 _ _ _ _ _ fact167 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact169 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact168 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact170 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact171 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact172 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact173 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact170 fact172 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact174 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact173 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact175 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h300 : Nonempty TopologyByExample.Telophase := condition155
  have _h301 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact152 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact176 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact175 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact177 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact178 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact177 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact179 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact180 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic11 _ _ fact179 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact181 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact180 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact182 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact178 fact181 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact183 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact182 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact184 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact185 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact184 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact186 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact187 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic30 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact188 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h320 : Nonempty TopologyByExample.Telophase := condition155
  have _h321 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact187 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact189 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact188 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact190 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact191 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h326 : Nonempty TopologyByExample.Telophase := condition155
  have _h327 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact190 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact192 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact193 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact194 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h332 : Nonempty TopologyByExample.Telophase := condition155
  have _h333 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact193 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact195 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact194 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact196 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact197 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic6 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact198 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic11 _ _ fact179 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact199 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact197 fact198 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact200 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact199 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition201 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := by
  have h346 : Nonempty TopologyByExample.Telophase := condition155
  let : Nonempty TopologyByExample.Telophase := h346
  have h347 : Nonempty TopologyByExample.NatUpperSpace := condition156
  let : Nonempty TopologyByExample.NatUpperSpace := h347
  have h345 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := inferInstance
  exact h345
theorem fact202 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h348 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition201
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact203 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic12 _ _ fact167 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact204 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h354 : Nonempty TopologyByExample.Telophase := condition155
  have _h355 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic26 _ _ _ fact203 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact205 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact206 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic27 _ _ _ fact163 fact154 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact207 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h362 : Nonempty TopologyByExample.Telophase := condition155
  have _h363 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic32 _ _ _ _ _ fact206 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact208 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact207 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact209 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact210 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic34 _ _ _ fact209 fact198 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact211 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact196 fact210 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact212 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact211 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact213 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact214 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic35 _ _ _ fact213 fact190 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact215 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact216 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h378 : Nonempty TopologyByExample.Telophase := condition155
  have _h379 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact215 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact217 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact216 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact218 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic36 _ _ _ fact213 fact179 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact219 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact163 fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact220 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact219 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact221 : T0Space TopologyByExample.Telophase :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact222 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact221 fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact223 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic0 _ _ fact222 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact224 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h395 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition201
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact225 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h398 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition201
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact226 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h402 : Nonempty TopologyByExample.Telophase := condition155
  have _h403 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic37 _ _ _ _ _ fact214 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic2 _ _ fact226 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact228 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  have _h407 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) := condition201
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact229 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact230 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact229 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact231 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact230 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact232 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic15 _ _ fact231 («conditional_rule.closed-extension-alexandrov-reflection» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact233 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact230 («conditional_rule.closed-extension-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact234 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact235 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact236 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact235 («conditional_rule.closed-extension-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact237 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h423 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h423
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact238 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact237 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact239 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact229 («conditional_rule.closed-extension-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact240 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact241 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic11 _ _ fact240 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact242 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact241 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact243 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact242 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact244 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact245 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact244 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact246 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ _ fact244 fact240 fact230 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact247 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact246 («conditional_rule.closed-extension-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact248 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact249 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h443 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h443
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact250 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ _ fact248 fact249 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact251 : ¬(Finite (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact250 («conditional_rule.closed-extension-finite» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact252 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h449 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h449
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact253 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact254 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact253 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition255 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h454 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h455 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h454
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h455
  have h453 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h454
    let h_nonempty := h455
    exact (inferInstance))
  exact h453
theorem fact256 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h456 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact257 : LocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact241 («conditional_rule.closed-extension-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact258 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic12 _ _ fact229 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact259 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact258 («conditional_rule.closed-extension-noetherian» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact260 : SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact252 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact261 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic39 _ _ _ _ fact244 fact241 fact229 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact262 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact261 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact263 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact262 («conditional_rule.closed-extension-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact264 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact240 fact231 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact265 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact264 («conditional_rule.closed-extension-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact266 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact248 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact267 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h479 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact268 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h482 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact269 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic2 _ _ fact261 («conditional_rule.closed-extension-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact270 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h487 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact271 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact272 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact273 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic20 _ _ _ fact271 fact272 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact274 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact273 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact275 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic15 _ _ fact274 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact276 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact277 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact276 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition278 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h501 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h501
theorem fact279 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h502 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h503 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic41 _ _ _ fact277 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact280 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact279 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact281 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact280 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact282 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact281 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact283 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact284 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h514 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h515 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic41 _ _ _ fact276 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact285 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact284 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact286 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact285 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact287 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact286 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact288 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact289 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact290 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact291 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact292 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact291 fact171 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact293 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ fact292 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact294 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact290 fact293 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact295 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact289 fact294 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact296 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact295 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact297 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact298 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact297 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact299 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact298 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact300 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic40 _ _ _ fact299 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact301 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact300 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact302 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact301 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact303 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact304 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic11 _ _ fact303 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact305 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic11 _ _ fact304 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact306 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact305 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact307 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact308 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact307 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact309 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact308 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact310 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact311 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic11 _ _ fact310 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact312 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact311 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact313 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact312 fact181 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact314 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact309 fact313 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact315 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact306 fact314 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact316 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact315 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact317 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact318 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact319 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact320 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact319 fact209 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact321 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact318 fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact322 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact317 fact321 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact323 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact322 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact324 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h576 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h577 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic44 _ _ _ fact190 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact325 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact326 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact325 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact327 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact328 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact329 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact328 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact330 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact329 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact331 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact332 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h590 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic7 _ _ fact331 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact333 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact334 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact333 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact335 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact334 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition336 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h597 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition337 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h598 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  let : Nonempty TopologyByExample.NatTopScottSpace := h598
  have h596 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h596
theorem fact338 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h599 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition337
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact339 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact311 fact180 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact340 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact308 fact339 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact341 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact305 fact340 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact342 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact341 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact343 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact299 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact344 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic40 _ _ _ fact343 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact345 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact344 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact346 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact345 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact347 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact348 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h621 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h622 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic45 _ _ _ _ _ fact347 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact349 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact348 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact350 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact349 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact351 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic33 _ _ _ fact350 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact352 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic12 _ _ fact331 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact353 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h633 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic7 _ _ fact352 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact354 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact353 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact355 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact354 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact356 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact355 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact357 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact358 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact357 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact359 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h644 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h645 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic41 _ _ _ fact358 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact360 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact359 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact361 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact360 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact362 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact361 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact363 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact272 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact364 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact363 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact365 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact366 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact365 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact367 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact368 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact369 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact368 fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact370 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic43 _ _ _ fact366 fact369 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact371 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact271 fact370 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact372 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic0 _ _ fact371 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact373 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h667 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition337
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact374 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h670 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition337
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact375 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h676 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h677 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic45 _ _ _ _ _ fact357 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact376 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic42 _ _ _ fact375 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact377 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact376 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic2 _ _ fact377 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact379 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h683 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition337
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact380 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic4 _ _ fact331 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact381 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h690 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h691 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic41 _ _ _ fact380 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact382 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact381 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact383 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic15 _ _ fact382 («conditional_rule.closed-extension-alexandrov-reflection» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact384 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact279 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact385 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact384 («conditional_rule.closed-extension-b-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact386 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact387 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact284 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact388 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact387 («conditional_rule.closed-extension-c-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact389 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition390 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h708 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h708
theorem fact391 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h709 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  have _h710 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic28 _ _ _ _ _ fact389 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact392 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact391 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact393 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact392 («conditional_rule.closed-extension-coherent» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact394 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact395 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact396 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact394 fact395 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact397 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact398 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact397 fact172 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact399 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact396 fact398 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact400 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact399 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact401 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact402 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ fact401 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact403 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact402 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact404 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact403 fact306 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact405 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact404 fact313 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact406 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact405 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact407 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact408 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact407 fact317 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact409 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact408 fact320 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact410 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact409 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact411 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact324 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact412 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact411 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact413 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact414 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h749 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h750 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic41 _ _ _ fact413 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact415 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact414 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact416 : ¬(Finite (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact415 («conditional_rule.closed-extension-finite» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact417 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact332 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact418 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact417 («conditional_rule.closed-extension-first-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition419 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h761 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  let : Nonempty TopologyByExample.PosetTwoZeros := h761
  have h762 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  let : Nonempty TopologyByExample.NatTopScottSpace := h762
  have h760 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h760
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition420 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h763 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition419
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h763
  have h759 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h759
theorem fact421 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h764 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic24 _ («conditional_rule.closed-extension-not-kc-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact422 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact402 fact305 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact423 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact422 fact339 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact424 : LocallyCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact423 («conditional_rule.closed-extension-locally-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact425 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic12 _ _ fact389 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact426 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h777 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  have _h778 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic26 _ _ _ fact425 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact427 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact426 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact428 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact427 («conditional_rule.closed-extension-noetherian» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact348 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact430 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact429 («conditional_rule.closed-extension-scott» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact431 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact353 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact432 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact431 («conditional_rule.closed-extension-second-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact433 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact359 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact434 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact433 («conditional_rule.closed-extension-sober» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact435 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h797 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  have _h798 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic31 _ _ _ fact272 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact436 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact435 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact437 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact436 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact438 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact439 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ fact438 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact440 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic29 _ _ _ fact439 fact271 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact441 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact440 fact369 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact442 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic0 _ _ fact441 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact443 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h811 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic24 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact444 : ¬(T2Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h814 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic24 _ («conditional_rule.closed-extension-not-t2» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact445 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact375 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic2 _ _ fact445 («conditional_rule.closed-extension-well-filtered» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact447 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h821 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic24 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact448 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact85 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact449 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact450 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact76 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact451 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic4 _ _ fact450 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact452 : BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact71 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact453 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic4 _ _ fact448 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact454 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic47 _ _ _ fact84 fact70 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact455 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic9 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact456 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact79 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact457 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact81 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact458 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact62 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact459 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact458 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact460 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic2 _ _ fact82 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact461 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic48 _ _ _ _ fact81 fact64 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact462 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic49 _ _ fact68 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact463 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic12 _ _ fact454 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic50 _ _ _ _ fact457 fact461 fact448 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact465 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic34 _ _ _ fact457 fact461 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact466 : TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact87 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact467 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic6 _ _ fact458 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact468 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic0 _ _ fact89 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact469 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic49 _ _ fact68 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.AlexandroffDuplicate (ℚ))))
theorem fact470 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic12 _ _ fact469 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact471 : TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ))) :=
  propLogic11 _ _ fact466 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact472 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))) :=
  propLogic18 _ _ _ fact468 fact470 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate (ℚ)))))
theorem fact473 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h875 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h876 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h875
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h876
  (by
    let X := ℝ
    let h_continuum := h875
    let h_uncountable := h876
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact474 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact473 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact475 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact476 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact477 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact478 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact479 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact476 fact478 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact480 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact479 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact481 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact482 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact483 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact482 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact484 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact485 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact482 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact486 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic11 _ _ fact485 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact487 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact486 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact488 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h898 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h899 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h898
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h899
  (by
    let X := ℝ
    let h_continuum := h898
    let h_uncountable := h899
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact489 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h901 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h902 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h901
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h902
  have h903 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h901
    let h_uncountable := h902
    exact (inferInstance))
  let : Infinite ℝ := h903
  (by
    let X := ℝ
    let h_continuum := h901
    let h_uncountable := h902
    let h_infinite := h903
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact490 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic51 _ _ _ _ fact475 fact488 fact489 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact491 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic12 _ _ fact473 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact492 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact491 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact493 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic4 _ _ fact477 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact494 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact495 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic27 _ _ _ fact494 fact474 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact496 : T0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact497 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h918 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h919 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h918
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h919
  have h920 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h918
    let h_uncountable := h919
    exact (inferInstance))
  let : Infinite ℝ := h920
  (by
    let X := ℝ
    let h_continuum := h918
    let h_uncountable := h919
    let h_infinite := h920
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact498 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic12 _ _ fact497 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact499 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ _ fact496 fact498 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact500 : PreirreducibleSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact501 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact502 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic11 _ _ fact501 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact503 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact504 : TopologyByExample.TDSpace TopologyByExample.CountableCoreExample.Point :=
  propLogic6 _ _ fact503 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact505 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact506 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CountableCoreExample.Point) :=
  propLogic52 _ _ fact505 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition507 : Nonempty TopologyByExample.CountableCoreExample.Point := by
  have h932 : Nonempty TopologyByExample.CountableCoreExample.Point := inferInstance
  exact h932
theorem fact508 : ¬(BaireSpace TopologyByExample.CountableCoreExample.Point) :=
  have _h933 : Nonempty TopologyByExample.CountableCoreExample.Point := condition507
  propLogic53 _ _ _ _ _ fact500 fact502 fact504 fact506 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-td-nonempty-implies-isolated-point» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact509 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact510 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact511 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact512 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact513 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact512 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact514 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact515 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact510 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact516 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact517 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ _ fact516 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact518 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic4 _ _ fact517 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact519 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ _ fact509 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact520 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic18 _ _ _ fact514 fact512 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact521 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic6 _ _ fact503 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact522 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ _ fact519 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact523 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic18 _ _ _ fact514 fact512 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact524 : T0Space TopologyByExample.CountableScottLattice.Space := inferInstance
theorem fact525 : TopologyByExample.WellFilteredSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.wellFilteredSpace
theorem fact526 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableScottLattice.Space) := TopologyByExample.CountableScottLattice.not_soberSpace
theorem fact527 : ¬(FirstCountableTopology TopologyByExample.CountableScottLattice.Space) :=
  propLogic54 _ _ _ _ fact524 fact525 fact526 (fun _ _ _ ↦ «conditional_rule.first-countable-well-filtered-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact528 : ¬(AlexandrovDiscrete TopologyByExample.CountableScottLattice.Space) :=
  propLogic4 _ _ fact527 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact529 : ¬(LocallyCompactSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic55 _ _ _ _ fact524 fact525 fact526 (fun _ _ _ ↦ «conditional_rule.well-filtered-locally-compact-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact530 : ¬(TopologyByExample.CSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact531 : ¬(TopologyByExample.BSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic4 _ _ fact530 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact532 : BaireSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.baireSpace
theorem fact533 : TopologyByExample.CoherentSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.coherentSpace
theorem fact534 : CompactSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.compactSpace
theorem fact535 : ¬(PrespectralSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic4 _ _ fact529 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact536 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic55 _ _ _ _ fact524 fact525 fact526 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact537 : Countable TopologyByExample.CountableScottLattice.Space := inferInstance
theorem fact538 : CountablyCompactSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic11 _ _ fact534 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact539 : TopologyByExample.DSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic21 _ _ _ fact524 fact525 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact540 : ¬(Finite TopologyByExample.CountableScottLattice.Space) :=
  propLogic5 _ _ _ fact524 fact526 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact541 : TopologyByExample.UltraconnectedSpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.CountableScottLattice.ultraconnectedSpace
theorem fact542 : NormalSpace TopologyByExample.CountableScottLattice.Space :=
  propLogic6 _ _ fact541 (fun _ ↦ «conditional_rule.ultraconnected-implies-normal» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact543 : ¬(PerfectlyNormalSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic13 _ _ _ fact538 fact527 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact544 : ¬(T1Space TopologyByExample.CountableScottLattice.Space) :=
  propLogic56 _ _ _ _ fact537 fact542 fact543 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact545 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic12 _ _ fact544 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact546 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic4 _ _ fact545 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact547 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic12 _ _ fact535 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact548 : TopologyByExample.ScottTopologySpace TopologyByExample.CountableScottLattice.Space := TopologyByExample.ScottCompleteLattice.scottTopologySpace
theorem fact549 : ¬(SecondCountableTopology TopologyByExample.CountableScottLattice.Space) :=
  propLogic12 _ _ fact527 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact550 : ¬(TopologyByExample.TDSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic19 _ _ _ fact548 fact528 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact551 : ¬(T2Space TopologyByExample.CountableScottLattice.Space) :=
  propLogic12 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact552 : ¬(TotallySeparatedSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic12 _ _ fact551 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact553 : ¬(ZeroDimensionalSpace TopologyByExample.CountableScottLattice.Space) :=
  propLogic18 _ _ _ fact524 fact552 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CountableScottLattice.Space)))
theorem fact554 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact555 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact556 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact557 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact558 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact556 fact557 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact559 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact558 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact560 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact561 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact560 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact562 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact559 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact563 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact564 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact563 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact565 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact566 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact565 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact567 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1024 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1024
  have h1025 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1024
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1025
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1024
    let h_infinite := h1025
    exact (Infinite.not_finite))
theorem fact568 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact555 fact567 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact569 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact559 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact570 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact554 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact571 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact570 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact572 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact573 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact571 fact572 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact574 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact573 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact575 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1040 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1040
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1040
    exact (not_countable))
theorem fact576 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact577 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact576 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact578 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact563 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact579 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ fact568 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact580 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact555 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact581 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic34 _ _ _ fact562 fact577 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact582 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic19 _ _ _ fact580 fact575 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact583 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact564 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact584 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact580 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact585 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic36 _ _ _ fact584 fact558 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact586 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic11 _ _ fact565 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact587 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
theorem fact588 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic3 _ _ fact587 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact589 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact590 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact591 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact592 : T1Space TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact593 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact592 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact594 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic6 _ _ fact593 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact595 : Countable TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact596 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact597 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic39 _ _ _ _ fact595 fact596 fact587 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact598 : ¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic4 _ _ fact597 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact599 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic7 _ _ fact598 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact600 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic8 _ _ _ fact594 fact599 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact601 : TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact596 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact602 : TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact603 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic57 _ _ _ _ _ fact595 fact601 fact602 fact587 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact604 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic7 _ _ fact603 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact605 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_compactSpace
theorem fact606 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic3 _ _ fact605 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact607 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact601 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact608 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact595 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact609 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic12 _ _ fact606 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact610 : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact611 : FirstCountableTopology TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact612 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic16 _ _ _ fact592 fact611 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact613 : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic4 _ _ fact597 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact614 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic3 _ _ fact613 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact615 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact596 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact616 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic12 _ _ fact606 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact617 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic34 _ _ _ fact608 fact612 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic58 _ _ _ _ _ fact617 fact615 fact594 fact599 (fun _ _ _ _ ↦ «conditional_rule.second-countable-locally-compact-scott-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact619 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic6 _ _ fact593 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact620 : T0Space TopologyByExample.CofiniteLeftRayRat :=
  propLogic6 _ _ fact592 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact621 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact620 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact622 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic19 _ _ _ fact596 fact587 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact623 : ¬(T2Space TopologyByExample.CofiniteLeftRayRat) :=
  propLogic59 _ _ _ _ fact595 fact596 fact622 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact624 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic3 _ _ fact623 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic3 _ _ fact597 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact626 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic19 _ _ _ fact615 fact588 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact627 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact628 : T1Space TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact627 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact629 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact630 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic6 _ _ fact629 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact631 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact632 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact631 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact633 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic35 _ _ _ fact630 fact632 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact634 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic5 _ _ _ fact628 fact633 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact635 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact636 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic27 _ _ _ fact635 fact634 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact637 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact636 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact638 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact639 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact627 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact640 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact641 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ fact640 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact642 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact641 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact643 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact644 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic12 _ _ fact643 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact645 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic13 _ _ _ fact642 fact644 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact646 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic23 _ _ _ fact639 fact645 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact647 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic11 _ _ fact638 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact648 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic21 _ _ _ fact627 fact647 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact649 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic21 _ _ _ fact648 fact647 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact650 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact649 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact651 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact652 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic12 _ _ fact631 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact653 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact654 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact655 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic60 _ _ _ fact627 fact643 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact656 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic12 _ _ fact655 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact657 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic27 _ _ _ fact635 fact634 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact658 : T0Space TopologyByExample.Helly.Space :=
  propLogic6 _ _ fact628 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact659 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact660 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact661 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact144 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact662 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact661 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact663 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic12 _ _ fact662 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact664 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic18 _ _ _ fact146 fact663 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact665 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact666 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic4 _ _ fact665 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact667 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact668 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic11 _ _ fact667 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact669 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic11 _ _ fact668 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact670 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact671 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic34 _ _ _ fact668 fact670 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact672 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic11 _ _ fact671 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact673 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic21 _ _ _ fact669 fact672 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact674 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact675 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact674 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact676 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact674 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact677 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic11 _ _ fact667 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact678 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact669 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact679 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact680 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact681 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic61 _ _ _ _ fact680 fact674 fact679 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact682 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact679 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact683 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic27 _ _ _ fact674 fact682 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact684 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic34 _ _ _ fact668 fact670 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact685 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact665 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact686 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact687 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact686 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact688 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact689 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic12 _ _ fact681 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact690 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact691 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact692 : PreconnectedSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact693 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact694 : ¬(DiscreteTopology TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic4 _ _ fact693 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact695 : ¬(Subsingleton TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic12 _ _ fact694 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact696 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic62 _ _ _ _ fact692 fact691 fact695 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact697 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic63 _ _ _ _ fact690 fact691 fact696 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CodedCylinderSpace.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition698 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h1237 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h1237
theorem fact699 : ¬(BaireSpace TopologyByExample.CodedCylinderSpace.Point) :=
  have _h1238 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition698
  propLogic4 _ _ fact697 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact700 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact699 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact701 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact702 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact701 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact703 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact704 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact691 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact705 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic4 _ _ fact693 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact706 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic64 _ _ _ _ _ fact702 fact703 fact704 fact705 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact707 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact706 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact708 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact709 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact703 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact710 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact704 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact711 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact702 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact712 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1260 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition698
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact713 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact705 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact714 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact701 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact715 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic18 _ _ _ fact703 fact705 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact716 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact715 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact717 : TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact691 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact718 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact717 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact719 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact691 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact720 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact719 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact721 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1279 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition698
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact722 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1282 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition698
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact723 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic18 _ _ _ fact703 fact705 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact723 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact725 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact474 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact726 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact480 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℝ)))
theorem fact727 : BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact481 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
theorem fact728 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact479 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℝ)))
theorem fact729 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact483 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
theorem fact730 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact485 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact731 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact487 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact732 : ¬(Countable (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact490 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℝ)))
theorem fact733 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact476 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
theorem fact734 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact492 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℝ)))
theorem fact735 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact473 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition736 : Nonempty (CofiniteTopology ℝ) := by
  have h1312 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1313 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1312
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1313
  have h1314 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1312
    let h_uncountable := h1313
    exact (inferInstance))
  let : Infinite ℝ := h1314
  have h1311 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1312
    let h_uncountable := h1313
    let h_infinite := h1314
    exact (inferInstance))
  exact h1311
theorem fact737 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1315 : Nonempty (CofiniteTopology ℝ) := condition736
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
theorem fact738 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact486 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact739 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact495 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℝ)))
theorem fact740 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact491 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact741 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact478 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
theorem fact742 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact494 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
theorem fact743 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact496 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact744 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1330 : Nonempty (CofiniteTopology ℝ) := condition736
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact745 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1333 : Nonempty (CofiniteTopology ℝ) := condition736
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact746 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic2 _ _ fact477 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact747 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1338 : Nonempty (CofiniteTopology ℝ) := condition736
  propLogic24 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact748 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact749 : BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact748 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact750 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic7 _ _ fact706 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact751 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact750 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact752 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact753 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact703 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact754 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact753 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact755 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact691 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact756 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact755 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact757 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact756 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact758 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic16 _ _ _ fact691 fact702 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact759 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact758 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition760 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := by
  have h1365 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.AlexandroffDuplicate.nonempty
  exact h1365
theorem fact761 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1366 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition760
  propLogic24 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact762 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic3 _ _ fact705 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact763 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact762 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact764 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact690 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact765 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic34 _ _ _ fact764 fact758 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact766 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact765 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact767 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic7 _ _ fact715 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact768 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact767 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact769 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact755 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact770 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact769 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact771 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact719 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact772 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic0 _ _ fact771 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact773 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1391 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition760
  propLogic24 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact774 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1394 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition760
  propLogic24 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic3 _ _ fact723 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact776 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic2 _ _ fact775 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact777 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact778 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact779 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact780 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact779 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact781 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact778 fact780 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact782 : TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact777 fact781 («conditional_rule.sum-coherent» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact783 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic0 _ _ fact782 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact784 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact785 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact786 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact785 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact787 : ¬(TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic31 _ _ _ fact786 («conditional_rule.sum-d-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact788 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic2 _ _ fact787 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact789 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact790 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact789 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact791 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact792 : SecondCountableTopology Bool :=
  propLogic11 _ _ fact791 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact793 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact792 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact794 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic66 _ _ _ fact790 fact793 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact795 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact796 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact795 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact797 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact798 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact797 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact799 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact796 fact798 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact800 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact794 fact799 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact801 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic0 _ _ fact800 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact802 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact789 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact803 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact802 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact804 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact805 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact803 fact804 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact806 : Finite Bool :=
  have h1446 : Finite Bool := inferInstance
  let : Finite Bool := h1446
  (by
    let X := Bool
    let h_finite := h1446
    exact (inferInstance))
theorem fact807 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic11 _ _ fact806 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact808 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic66 _ _ _ fact805 fact807 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact809 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact810 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact811 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact809 fact810 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact812 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact808 fact811 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact813 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic0 _ _ fact812 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact814 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1459 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1459
  have h1460 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1459
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1460
  have h1461 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1459
    let h_nontrivial := h1460
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1461
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1459
    let h_nontrivial := h1460
    let h_nonempty := h1461
    exact (inferInstance))
theorem fact815 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact814 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact816 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1464 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1464
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1464
    exact (not_countable))
theorem fact817 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic19 _ _ _ fact815 fact816 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact818 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic67 _ _ _ fact817 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact819 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic26 _ _ _ fact818 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact820 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic2 _ _ fact819 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact821 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact822 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic35 _ _ _ fact821 fact785 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact823 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic4 _ _ fact822 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact824 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact823 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact825 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic31 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact826 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic2 _ _ fact825 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact827 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact804 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact828 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact829 : TopologyByExample.ScatteredSpace Bool :=
  propLogic11 _ _ fact828 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact830 : T0Space Bool :=
  propLogic11 _ _ fact829 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact831 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic66 _ _ _ fact827 fact830 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact832 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact833 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact821 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact834 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic46 _ _ _ fact831 fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact835 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic0 _ _ fact834 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact836 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact822 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact837 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic31 _ _ _ fact836 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact838 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic2 _ _ fact837 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) ⊕ ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact839 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic0 _ _ fact781 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact840 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact841 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic2 _ _ fact786 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact842 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic0 _ _ fact799 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact843 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic0 _ _ fact811 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact844 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact795 fact797 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact845 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic0 _ _ fact844 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact846 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic2 _ _ fact824 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact847 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic0 _ _ fact833 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact848 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic2 _ _ fact836 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact849 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact850 : T2Space ℝ :=
  propLogic11 _ _ fact849 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact851 : T1Space ℝ :=
  propLogic6 _ _ fact850 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact852 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact853 : PreconnectedSpace ℝ :=
  propLogic6 _ _ fact852 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact854 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition855 : Nonempty ℝ := by
  have h1530 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h1530
theorem fact856 : ¬(Subsingleton ℝ) :=
  have _h1531 : Nonempty ℝ := condition855
  propLogic12 _ _ fact854 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact857 : ¬(DiscreteTopology ℝ) :=
  propLogic68 _ _ _ fact853 fact856 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact858 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic5 _ _ _ fact851 fact857 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact859 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h1535 : Nonempty ℝ := condition855
  have _h1536 : Nonempty ℝ := condition855
  propLogic69 _ _ fact858 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact860 : TopologyByExample.KCSpace ℝ :=
  propLogic6 _ _ fact850 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact861 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact862 : ¬(IndiscreteTopology ℝ) :=
  propLogic12 _ _ fact861 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact863 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic13 _ _ _ fact853 fact862 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact864 : ¬(PrespectralSpace ℝ) :=
  propLogic23 _ _ _ fact860 fact863 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact865 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic4 _ _ fact864 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact866 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h1549 : Nonempty ℝ := condition855
  have _h1550 : Nonempty ℝ := condition855
  propLogic69 _ _ fact865 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact867 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact868 : BaireSpace ℝ :=
  propLogic6 _ _ fact867 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact869 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact870 : LocallyCompactSpace ℝ :=
  propLogic34 _ _ _ fact853 fact869 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact871 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic11 _ _ fact860 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact872 : BaireSpace (ℝ × ℝ) :=
  have _h1559 : Nonempty ℝ := condition855
  have _h1560 : Nonempty ℝ := condition855
  propLogic70 _ _ _ _ _ fact868 fact870 fact871 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact873 : TopologyByExample.TDSpace ℝ :=
  propLogic6 _ _ fact851 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact874 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic27 _ _ _ fact873 fact858 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact875 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h1567 : Nonempty ℝ := condition855
  have _h1568 : Nonempty ℝ := condition855
  propLogic69 _ _ fact874 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact876 : T2Space (ℝ × ℝ) :=
  propLogic71 _ _ fact850 fact850 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact877 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact876 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact878 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact877 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact879 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h1577 : Nonempty ℝ := condition855
  have _h1578 : Nonempty ℝ := condition855
  propLogic69 _ _ fact861 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact880 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h1581 : Nonempty ℝ := condition855
  have _h1582 : Nonempty ℝ := condition855
  propLogic69 _ _ fact864 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact881 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic6 _ _ fact870 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact882 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact881 fact881 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact883 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact884 : ¬(Countable ℝ) :=
  propLogic68 _ _ _ fact883 fact856 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact885 : ¬(Countable (ℝ × ℝ)) :=
  have _h1591 : Nonempty ℝ := condition855
  have _h1592 : Nonempty ℝ := condition855
  propLogic69 _ _ fact884 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact886 : TopologyByExample.DSpace ℝ :=
  propLogic6 _ _ fact851 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact887 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact886 fact886 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact888 : ¬(Finite ℝ) :=
  propLogic12 _ _ fact861 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact889 : ¬(Finite (ℝ × ℝ)) :=
  have _h1601 : Nonempty ℝ := condition855
  have _h1602 : Nonempty ℝ := condition855
  propLogic69 _ _ fact888 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact890 : SecondCountableTopology ℝ :=
  propLogic11 _ _ fact869 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact891 : FirstCountableTopology ℝ :=
  propLogic6 _ _ fact890 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact892 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic71 _ _ fact891 fact891 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact893 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact870 fact870 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact894 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic12 _ _ fact861 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact895 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h1615 : Nonempty ℝ := condition855
  have _h1616 : Nonempty ℝ := condition855
  propLogic69 _ _ fact894 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact896 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic27 _ _ _ fact873 fact858 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact897 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h1621 : Nonempty ℝ := condition855
  have _h1622 : Nonempty ℝ := condition855
  propLogic72 _ _ _ fact896 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact898 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic71 _ _ fact890 fact890 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact899 : TopologyByExample.SoberSpace ℝ :=
  propLogic6 _ _ fact850 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact900 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact899 fact899 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact901 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact873 fact873 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact902 : T0Space ℝ :=
  propLogic6 _ _ fact851 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact903 : T0Space (ℝ × ℝ) :=
  propLogic71 _ _ fact902 fact902 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact904 : T1Space (ℝ × ℝ) :=
  propLogic71 _ _ fact851 fact851 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact905 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic71 _ _ fact871 fact871 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact906 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1641 : Nonempty ℝ := condition855
  have _h1642 : Nonempty ℝ := condition855
  propLogic69 _ _ fact863 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact907 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact908 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact909 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact910 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic73 _ _ _ _ fact907 fact908 fact909 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact911 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact912 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic11 _ _ fact911 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact913 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic11 _ _ fact912 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact914 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact915 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic34 _ _ _ fact912 fact914 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact916 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic11 _ _ fact915 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact917 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic21 _ _ _ fact913 fact916 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact918 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact919 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact920 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic11 _ _ fact911 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact921 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact913 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact922 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic12 _ _ fact909 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact923 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact908 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact924 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact925 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic12 _ _ fact924 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact926 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic12 _ _ fact925 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact927 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic4 _ _ fact926 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact928 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact929 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic34 _ _ _ fact912 fact914 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact930 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic12 _ _ fact925 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact931 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic12 _ _ fact930 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact932 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ _ fact907 fact931 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact933 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact934 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact935 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic4 _ _ fact934 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact936 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ _ fact933 fact935 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition937 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1684 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1685 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1684
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1685
  have h1683 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1684
    let h_nonempty := h1685
    exact (inferInstance))
  exact h1683
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1687 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1687
theorem fact939 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1686 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1688 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact936 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact940 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact941 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic4 _ _ fact940 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact942 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1693 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1694 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact941 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact943 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1698 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1698
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact944 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact945 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic11 _ _ fact944 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact946 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact947 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic11 _ _ fact946 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact948 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1703 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1704 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic74 _ _ _ _ _ _ _ fact943 fact945 fact947 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact949 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1707 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1708 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact940 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact950 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact951 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1711 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1712 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic75 _ _ _ _ _ fact950 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact952 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1716 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1716
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact953 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact954 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact952 fact953 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact955 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact956 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact955 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact957 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact956 fact944 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact958 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact959 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact958 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact960 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact959 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact961 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact945 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact962 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact960 fact961 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact963 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact964 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1732 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1733 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact963 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact965 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact966 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1736 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1737 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact965 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact967 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact963 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact968 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1742 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1743 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact967 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact969 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact958 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact970 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact971 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact970 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact972 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact969 fact971 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact973 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact950 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact974 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1754 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1755 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic76 _ _ _ fact973 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact975 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact959 fact945 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact976 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact977 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1760 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact976 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact978 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact979 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1764 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1765 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic77 _ _ _ _ _ fact978 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact980 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1770 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1770
  have h1771 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1770
    let h_countable_bounded := h1771
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact981 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact980 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact982 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1773 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic7 _ _ fact981 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact983 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact984 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic35 _ _ _ fact983 fact965 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact985 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact986 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1781 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1782 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact985 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact987 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic36 _ _ _ fact983 fact958 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact988 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact989 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact987 fact988 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact990 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact991 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact983 fact990 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact992 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact965 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact993 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1797 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1798 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact992 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact994 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic12 _ _ fact973 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact995 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1803 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1804 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact994 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact996 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1807 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1808 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic45 _ _ _ _ _ fact984 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact997 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1811 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1812 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact934 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact998 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact999 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact998 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1000 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact998 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1001 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact1000 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1002 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1003 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic34 _ _ _ fact1001 fact1002 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1004 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact1003 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1826 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1826
theorem fact1006 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1825 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1827 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic74 _ _ _ _ _ _ _ fact943 fact999 fact1004 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1007 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact958 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1008 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic11 _ _ fact1007 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1009 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1008 fact1001 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1010 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact1011 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1836 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1837 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic75 _ _ _ _ _ fact1010 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1012 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1013 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact952 fact1012 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1014 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact999 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1015 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact960 fact1014 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1016 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact980 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1017 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1848 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1849 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1016 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1018 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1852 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1853 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact965 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact1020 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact1019 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1021 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1858 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1859 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1020 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1022 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact998 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1023 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact969 fact1022 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1024 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic4 _ _ fact984 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1025 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1868 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1869 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic78 _ _ _ fact1024 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1026 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact959 fact999 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic12 _ _ fact1010 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1028 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1876 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1877 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic44 _ _ _ fact1027 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1029 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1880 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1881 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic45 _ _ _ _ _ fact1019 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1030 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1884 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic7 _ _ fact981 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1031 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1887 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1888 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact985 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1032 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1033 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact983 fact1032 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1034 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1893 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1894 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact992 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1035 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact992 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1036 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1899 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1900 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1035 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1037 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1903 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1904 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic45 _ _ _ _ _ fact984 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1038 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1039 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic61 _ _ _ _ fact983 fact1038 fact1016 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1040 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic12 _ _ fact1039 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1041 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1912 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1913 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1040 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1042 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1043 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic4 _ _ fact1042 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1044 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1919 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1919
theorem fact1045 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1918 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1920 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic44 _ _ _ fact1043 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1046 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1047 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic4 _ _ fact1046 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1048 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1925 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1926 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic44 _ _ _ fact1047 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1049 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact1050 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1049 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1051 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic11 _ _ fact1050 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1052 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact1053 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic11 _ _ fact1052 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1054 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1935 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1936 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic74 _ _ _ _ _ _ _ fact943 fact1051 fact1053 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1055 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1939 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1940 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic44 _ _ _ fact1046 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1056 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact955 fact1049 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1057 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ fact1056 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact1058 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1049 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1059 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact952 fact1058 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1060 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact956 fact1050 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1061 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1051 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1062 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact960 fact1061 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1063 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1957 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1958 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact1016 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1064 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1961 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1962 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact965 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1065 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1965 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1966 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact1020 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1066 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1969 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  propLogic7 _ _ fact1042 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1067 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1972 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1973 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic78 _ _ _ fact1024 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1068 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact959 fact1051 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1978 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1979 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic45 _ _ _ _ _ fact1019 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1070 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1982 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic7 _ _ fact981 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1071 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1985 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1986 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact985 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1072 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1073 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1989 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1990 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic44 _ _ _ fact1072 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1074 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1075 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic21 _ _ _ fact983 fact1074 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1076 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1995 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h1996 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact992 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1077 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1999 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h2000 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact1035 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1078 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2003 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h2004 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic45 _ _ _ _ _ fact984 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1079 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h2007 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition937
  have _h2008 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic41 _ _ _ fact1040 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1080 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h2014 : Countable ℕ := inferInstance
  let : Countable ℕ := h2014
  have h2015 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2015
  (by
    let X := ℕ
    let h_countable := h2014
    let h_infinite := h2015
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact1081 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic30 _ _ _ fact30 fact1080 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact1082 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1081 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1083 : Nonempty (CofiniteTopology ℕ) := by
  have h2019 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2019
  have h2018 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2019
    exact (inferInstance))
  exact h2018
theorem fact1084 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2020 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2021 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1082 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1085 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact1086 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact1085 fact11 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1087 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1086 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact1088 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2030 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2031 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1087 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1089 : Countable (CofiniteTopology ℕ) :=
  have h2037 : Countable ℕ := inferInstance
  let : Countable ℕ := h2037
  (by
    let X := ℕ
    let h_countable := h2037
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1090 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h2039 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2039
  (by
    let X := ℕ
    let h_infinite := h2039
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1091 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ _ fact1089 fact0 fact1090 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact1092 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h2041 : Nonempty (CofiniteTopology ℕ) := condition1083
  propLogic4 _ _ fact1091 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact1093 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2043 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2044 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic79 _ _ _ _ _ _ _ fact1092 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1094 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2047 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2048 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1086 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1095 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2051 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic75 _ _ _ _ _ fact1010 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1096 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact19 fact1012 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1097 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact27 fact1014 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1098 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1099 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1089 fact1098 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1100 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1085 fact1002 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1101 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact1102 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact1101 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact1103 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact1102 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact1104 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2067 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1103 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1105 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact40 fact1022 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1106 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1107 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2075 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2076 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic78 _ _ _ fact1106 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1108 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact26 fact999 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1109 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2081 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2082 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic44 _ _ _ fact1027 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1110 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ _ fact23 fact1085 fact11 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact1111 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2087 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2088 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic45 _ _ _ _ _ fact1110 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1112 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic34 _ _ _ fact1098 fact1022 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1113 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact39 fact1112 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1114 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2095 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact11 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1115 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact1116 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic36 _ _ _ fact1032 fact998 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1117 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1115 fact1116 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1118 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact52 fact1032 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1119 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact1120 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2107 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic44 _ _ _ fact1119 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1121 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2111 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2112 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact3 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1122 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2115 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2116 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic45 _ _ _ _ _ fact10 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1123 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h2120 : Nonempty (CofiniteTopology ℕ) := condition1083
  propLogic80 _ _ _ _ _ _ fact19 fact39 fact0 fact1090 fact31 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact1124 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2122 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2123 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1123 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1125 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2126 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2127 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact936 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1126 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2130 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2131 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact941 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1127 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2134 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2135 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic74 _ _ _ _ _ _ _ fact481 fact945 fact947 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1128 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2138 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2139 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact940 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1129 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2142 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2143 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic75 _ _ _ _ _ fact950 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1130 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact484 fact953 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1131 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact485 fact944 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1132 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact487 fact961 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1133 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2152 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2153 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact963 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1134 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1135 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact476 fact1134 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1136 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2160 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2161 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact967 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1137 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2164 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic7 _ _ fact473 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1138 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2167 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2168 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic76 _ _ _ fact973 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1139 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact486 fact945 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1140 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2173 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact976 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1141 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2177 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2178 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic77 _ _ _ _ _ fact978 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1142 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2181 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic7 _ _ fact491 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1143 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2184 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2185 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact478 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1144 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact494 fact988 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1145 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact496 fact990 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1146 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact475 fact933 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1147 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2194 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2195 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact994 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1148 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2198 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic45 _ _ _ _ _ fact477 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1149 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2202 : Nonempty (CofiniteTopology ℝ) := condition736
  have _h2203 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact934 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1150 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact365 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1151 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2208 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2208
theorem fact1152 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2209 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2210 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic74 _ _ _ _ _ _ _ fact1150 fact999 fact1004 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1153 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact307 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1154 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact1153 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1155 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1154 fact1001 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1156 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2219 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic75 _ _ _ _ _ fact1010 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1157 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2223 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact299 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1158 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact1153 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1159 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic11 _ _ fact1000 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1160 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1158 fact1159 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1161 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact309 fact1014 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1162 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact318 fact1098 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1163 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1164 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1163 fact1002 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1165 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact299 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1166 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2241 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2242 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1165 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1167 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact307 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1168 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1167 fact1022 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1169 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1170 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact297 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1171 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic4 _ _ fact1170 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1172 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact1169 fact1171 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1173 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic68 _ _ _ fact1158 fact1172 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1174 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2257 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic78 _ _ _ fact1173 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1175 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact308 fact999 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1176 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2263 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2264 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact343 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1177 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact1154 fact1163 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1178 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic34 _ _ _ fact1001 fact1002 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1179 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic81 _ _ _ _ _ fact1177 fact1178 fact309 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1180 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact318 fact1167 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1181 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1180 fact1112 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1182 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic82 _ _ _ fact365 fact366 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1183 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1182 fact1003 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1184 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact366 fact1032 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1185 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1186 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic12 _ _ fact1185 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1187 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic13 _ _ _ fact1169 fact1186 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1188 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic30 _ _ _ fact365 fact1187 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1189 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2289 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2290 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1188 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1190 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1191 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact1169 fact318 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1192 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic8 _ _ _ fact1191 fact1170 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1193 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic35 _ _ _ fact1190 fact1192 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1194 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2299 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2300 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1193 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1195 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic11 _ _ fact1182 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1196 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1195 fact1004 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1197 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2307 : Nonempty TopologyByExample.KhalimskyLine := condition1151
  have _h2308 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1172 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1198 : Nonempty (OnePoint ℚ) := by
  have h2311 : Nonempty (OnePoint ℚ) := inferInstance
  exact h2311
theorem fact1199 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2312 : Nonempty (OnePoint ℚ) := condition1198
  have _h2313 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact936 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1200 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2316 : Nonempty (OnePoint ℚ) := condition1198
  have _h2317 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact941 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1201 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact1202 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic6 _ _ fact1201 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact1203 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1204 : ¬(BaireSpace ℚ) :=
  propLogic83 _ _ _ _ fact80 fact1202 fact1203 (fun _ _ _ ↦ «conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := (ℚ)))
theorem fact1205 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic84 _ _ _ _ _ _ _ _ _ _ fact1204 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1206 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2328 : Nonempty (OnePoint ℚ) := condition1198
  have _h2329 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic79 _ _ _ _ _ _ _ fact1205 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1207 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2332 : Nonempty (OnePoint ℚ) := condition1198
  have _h2333 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact940 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1208 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2336 : Nonempty (OnePoint ℚ) := condition1198
  have _h2337 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic75 _ _ _ _ _ fact950 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1209 : CompactSpace (OnePoint ℚ) :=
  propLogic9 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact1210 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1209 fact953 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1211 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic85 _ _ _ _ _ _ _ _ _ _ fact74 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1212 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic4 _ _ fact1211 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact1213 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2348 : Nonempty (OnePoint ℚ) := condition1198
  have _h2349 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact1212 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1214 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic86 _ _ _ _ fact78 («conditional_rule.one-point-compactification-core-compact» (X := (ℚ)))
theorem fact1215 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2354 : Nonempty (OnePoint ℚ) := condition1198
  have _h2355 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic41 _ _ _ fact1214 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1216 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2358 : Nonempty (OnePoint ℚ) := condition1198
  have _h2359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact963 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1217 : T1Space (OnePoint ℚ) :=
  propLogic1 _ _ fact61 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact1218 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic6 _ _ fact1217 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact1219 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1218 fact1134 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1220 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2368 : Nonempty (OnePoint ℚ) := condition1198
  have _h2369 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact967 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1221 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact1222 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2372 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic7 _ _ fact1221 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1223 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2375 : Nonempty (OnePoint ℚ) := condition1198
  have _h2376 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic76 _ _ _ fact973 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1224 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2379 : Nonempty (OnePoint ℚ) := condition1198
  have _h2380 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic78 _ _ _ fact1211 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2383 : Nonempty (OnePoint ℚ) := condition1198
  have _h2384 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact976 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1226 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2387 : Nonempty (OnePoint ℚ) := condition1198
  have _h2388 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic77 _ _ _ _ _ fact978 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1227 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic12 _ _ fact1221 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact1228 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2393 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic7 _ _ fact1227 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1229 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic87 _ _ _ _ _ _ _ _ _ _ fact60 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1230 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1229 fact946 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1231 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic6 _ _ fact1217 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact1232 : TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1231 fact988 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1233 : T0Space (OnePoint ℚ) :=
  propLogic1 _ _ fact88 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact1234 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1233 fact990 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1235 : T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1217 fact933 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1236 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2410 : Nonempty (OnePoint ℚ) := condition1198
  have _h2411 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact994 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1237 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ fact60 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1238 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1237 fact947 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1239 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2418 : Nonempty (OnePoint ℚ) := condition1198
  have _h2419 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition938
  propLogic44 _ _ _ fact934 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1240 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic29 _ _ _ fact397 fact237 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1241 : CompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1240 fact1012 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1242 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic29 _ _ _ fact312 fact242 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1243 : TopologyByExample.CoreCompactSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1242 fact1014 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1244 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic29 _ _ _ fact319 fact244 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1245 : Countable (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1244 fact1098 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1246 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2435 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h2436 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic31 _ _ _ fact246 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1247 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2439 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h2439
  have h2440 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2440
  have h2438 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2438
theorem fact1248 : ¬(TopologyByExample.DSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2441 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1247
  have _h2442 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1246 («conditional_rule.product-d-space» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1249 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2446 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  have _h2447 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition255
  propLogic31 _ _ _ fact264 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1250 : ¬(TopologyByExample.TDSpace (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2449 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1247
  have _h2450 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic41 _ _ _ fact1249 («conditional_rule.product-t-d» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1251 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic29 _ _ _ fact368 fact248 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1252 : T0Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic21 _ _ _ fact1251 fact1032 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1253 : ¬(T1Space (((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2457 : Nonempty ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1247
  have _h2458 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1005
  propLogic44 _ _ _ fact1119 («conditional_rule.product-t1» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1254 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2461 : Nonempty TopologyByExample.Telophase := condition155
  have _h2462 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic31 _ _ _ fact380 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1255 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2465 : Nonempty TopologyByExample.Telophase := condition155
  have _h2466 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic31 _ _ _ fact277 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1256 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2469 : Nonempty TopologyByExample.Telophase := condition155
  have _h2470 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic31 _ _ _ fact276 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1257 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2473 : Nonempty TopologyByExample.Telophase := condition155
  have _h2474 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic28 _ _ _ _ _ fact167 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1258 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ _ fact170 fact397 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1259 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2479 : Nonempty TopologyByExample.Telophase := condition155
  have _h2480 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic26 _ _ _ fact152 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1260 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ _ fact178 fact312 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1261 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2485 : Nonempty TopologyByExample.Telophase := condition155
  have _h2486 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic26 _ _ _ fact187 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1262 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact1263 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1264 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ _ fact1262 fact1263 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1265 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2495 : Nonempty TopologyByExample.Telophase := condition155
  have _h2496 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic31 _ _ _ fact413 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1266 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2499 : Nonempty TopologyByExample.Telophase := condition155
  propLogic7 _ _ fact331 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1267 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2502 : Nonempty TopologyByExample.Telophase := condition155
  have _h2503 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic26 _ _ _ fact203 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2506 : Nonempty TopologyByExample.Telophase := condition155
  have _h2507 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic37 _ _ _ _ _ fact347 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1269 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2510 : Nonempty TopologyByExample.Telophase := condition155
  propLogic7 _ _ fact352 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1270 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2513 : Nonempty TopologyByExample.Telophase := condition155
  have _h2514 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic31 _ _ _ fact358 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1271 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact367 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1272 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ _ fact163 fact1271 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1273 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic29 _ _ _ fact221 fact368 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1274 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2523 : Nonempty TopologyByExample.Telophase := condition155
  have _h2524 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition278
  propLogic37 _ _ _ _ _ fact357 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1275 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact1276 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2527 : Nonempty TopologyByExample.Telophase := condition155
  have _h2528 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic89 _ _ _ _ _ _ _ fact1275 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1277 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic27 _ _ _ fact171 fact193 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1278 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2533 : Nonempty TopologyByExample.Telophase := condition155
  have _h2534 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic90 _ _ _ fact1277 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1279 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic29 _ _ _ fact177 fact180 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1280 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1281 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2539 : Nonempty TopologyByExample.Telophase := condition155
  have _h2540 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact1280 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1282 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic12 _ _ fact1280 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1283 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2545 : Nonempty TopologyByExample.Telophase := condition155
  have _h2546 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact1282 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1284 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic12 _ _ fact1282 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1285 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic18 _ _ _ fact213 fact1284 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1286 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2553 : Nonempty TopologyByExample.Telophase := condition155
  have _h2554 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic31 _ _ _ fact1285 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1287 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1288 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h2557 : Nonempty TopologyByExample.Telophase := condition155
  have _h2558 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic91 _ _ _ _ _ _ _ fact1287 fact1051 fact1053 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1289 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2561 : Nonempty TopologyByExample.Telophase := condition155
  have _h2562 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic28 _ _ _ _ _ fact167 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1290 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact1291 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2565 : Nonempty TopologyByExample.Telophase := condition155
  have _h2566 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic31 _ _ _ fact1290 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1292 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic21 _ _ _ fact1074 fact1053 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1293 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1262 fact1292 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1294 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact1295 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic27 _ _ _ fact1049 fact1294 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1296 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2575 : Nonempty TopologyByExample.Telophase := condition155
  have _h2576 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic90 _ _ _ fact1295 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1297 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1298 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1297 fact1052 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1299 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2581 : Nonempty TopologyByExample.Telophase := condition155
  have _h2582 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic31 _ _ _ fact1072 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1300 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact221 fact1074 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1301 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic12 _ _ fact1072 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1302 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2589 : Nonempty TopologyByExample.Telophase := condition155
  have _h2590 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic31 _ _ _ fact1301 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1303 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic12 _ _ fact1301 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1304 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2595 : Nonempty TopologyByExample.Telophase := condition155
  have _h2596 : Nonempty TopologyByExample.SpecRealSpace := condition1044
  propLogic31 _ _ _ fact1303 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1305 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic11 _ _ fact1297 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1306 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic29 _ _ _ fact1305 fact1053 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1307 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic4 _ _ fact249 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1308 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1309 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic11 _ _ fact1308 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1310 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic19 _ _ _ fact1309 fact1307 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1311 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic30 _ _ _ fact244 fact1310 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1312 : BaireSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (CofiniteTopology ℕ)))
theorem fact1313 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact1314 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic11 _ _ fact1313 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact1315 : BaireSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1314 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact1316 : BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1312 fact1315 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1317 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic13 _ _ _ fact40 fact3 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1318 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic92 _ _ _ fact0 fact1317 («conditional_rule.alexandroff-duplicate-coherent-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact1319 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic41 _ _ _ fact1318 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1320 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact1321 : T2Space TopologyByExample.MetricFan :=
  propLogic11 _ _ fact1320 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact1322 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1321 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact1323 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact1324 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic20 _ _ _ fact1322 fact1323 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact1325 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic44 _ _ _ fact1324 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1326 : T1Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact0 («conditional_rule.alexandroff-duplicate-t1» (X := (CofiniteTopology ℕ)))
theorem fact1327 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact1326 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact1328 : T1Space TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1321 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact1329 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1328 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact1330 : TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1327 fact1329 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1331 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic93 _ _ _ fact0 fact40 («conditional_rule.alexandroff-duplicate-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1332 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1320 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact1333 : FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1331 fact1332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1334 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact1106 («conditional_rule.alexandroff-duplicate-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact1335 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic41 _ _ _ fact1334 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1336 : ¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic44 _ _ _ fact1323 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1337 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic15 _ _ fact11 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (CofiniteTopology ℕ)))
theorem fact1338 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic41 _ _ _ fact1337 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1339 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact1326 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact1340 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1328 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact1341 : TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1339 fact1340 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1342 : T0Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact52 («conditional_rule.alexandroff-duplicate-t0» (X := (CofiniteTopology ℕ)))
theorem fact1343 : T0Space TopologyByExample.MetricFan :=
  propLogic11 _ _ fact1314 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact1344 : T0Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1342 fact1343 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1345 : T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic65 _ _ _ fact1326 fact1328 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1346 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact3 («conditional_rule.alexandroff-duplicate-t2» (X := (CofiniteTopology ℕ)))
theorem fact1347 : ¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic41 _ _ _ fact1346 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1348 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic2 _ _ fact10 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1349 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic41 _ _ _ fact1348 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1350 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1351 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic20 _ _ _ fact832 fact1350 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1352 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1351 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1353 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1354 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic4 _ _ fact1353 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1355 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1354 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1356 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1357 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact561 fact1356 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1358 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1359 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact568 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1360 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact779 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1361 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic11 _ _ fact1360 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1362 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact1361 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1363 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact574 fact1362 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1364 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact575 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1365 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact567 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1366 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact578 fact798 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1367 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1368 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic27 _ _ _ fact779 fact1367 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1369 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1368 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1370 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact573 fact1361 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1371 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact579 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1372 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact581 fact810 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1373 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact582 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1374 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1350 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1375 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic46 _ _ _ fact584 fact832 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1376 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ fact1350 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1377 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1376 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1378 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ fact1376 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1379 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1378 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1380 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic12 _ _ fact1378 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1381 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic18 _ _ _ fact832 fact1380 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1382 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic31 _ _ _ fact1381 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1383 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact19 fact953 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1384 : CompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact638 fact1383 («conditional_rule.sum-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1385 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact27 fact961 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1386 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact650 fact1385 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1387 : ¬(Countable ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic40 _ _ _ fact632 («conditional_rule.sum-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1388 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1085 fact1134 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1389 : TopologyByExample.DSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact651 fact1388 («conditional_rule.sum-d-space» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1390 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact40 fact971 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1391 : FirstCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact654 fact1390 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1392 : ¬(SecondCountableTopology ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic40 _ _ _ fact652 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1393 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact1115 fact988 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1394 : TopologyByExample.TDSpace ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact635 fact1393 («conditional_rule.sum-t-d» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1395 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact52 fact990 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1396 : T0Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact658 fact1395 («conditional_rule.sum-t0» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1397 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic21 _ _ _ fact0 fact933 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1398 : T1Space ((TopologyByExample.Helly.Space) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic43 _ _ _ fact628 fact1397 («conditional_rule.sum-t1» (X := (TopologyByExample.Helly.Space)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact1399 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1400 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact1356 fact1399 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1401 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact1150 fact1400 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1402 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1403 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic31 _ _ _ fact1402 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1404 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1405 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1404 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1406 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact780 fact1405 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1407 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact290 fact1406 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1408 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic26 _ _ _ fact299 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1409 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1410 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic11 _ _ fact1409 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1411 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact1410 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1412 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact1362 fact1411 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1413 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact309 fact1412 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1414 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact1415 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1416 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact1414 fact1415 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1417 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact318 fact1416 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1418 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic11 _ _ fact1409 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1419 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact798 fact1418 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1420 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact1167 fact1419 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1421 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact1361 fact1410 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1422 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact308 fact1421 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1423 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1424 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact810 fact1423 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1425 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact1177 fact1424 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1426 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic34 _ _ _ fact1415 fact1418 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1427 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact797 fact1426 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1428 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact1180 fact1427 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1429 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1430 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact832 fact1429 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1431 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic46 _ _ _ fact366 fact1430 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1432 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact1433 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4 _ _ fact1432 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1434 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4 _ _ fact1433 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1435 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1434 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1436 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1433 («conditional_rule.sum-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1437 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact1438 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1437 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1439 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic27 _ _ _ fact1438 fact1434 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1440 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1439 («conditional_rule.sum-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1441 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact1442 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1441 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1443 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h2844 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2844
  have h2845 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2844
    exact (inferInstance))
  let : Nonempty Bool := h2845
  (by
    let I := Bool
    let h_nontrivial := h2844
    let h_nonempty := h2845
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact1444 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4 _ _ fact1443 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1445 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4 _ _ fact1444 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1446 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1445 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1447 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1432 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1448 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact1449 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1448 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1450 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact27 fact306 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1451 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic43 _ _ _ fact1449 fact1450 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1452 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact1453 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1452 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1454 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ fact1443 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1455 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic30 _ _ _ fact1453 fact1454 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1456 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1455 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1457 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1437 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1458 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact1459 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact1085 fact1458 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1460 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic43 _ _ _ fact1457 fact1459 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1461 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic12 _ _ fact1441 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1462 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic4 _ _ fact1461 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1463 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1462 («conditional_rule.sum-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1464 : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem fact1465 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic94 _ _ _ fact317 fact304 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1466 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact1465 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1467 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact40 fact1466 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1468 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic43 _ _ _ fact1464 fact1467 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1469 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1461 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1470 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic27 _ _ _ fact1438 fact1434 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1471 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic40 _ _ _ fact1470 («conditional_rule.sum-scott» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1472 : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h2896 : Finite Bool := inferInstance
  let : Finite Bool := h2896
  have h2897 : Countable Bool := (by
    let I := Bool
    let h_finite := h2896
    exact (inferInstance))
  let : Countable Bool := h2897
  (by
    let I := Bool
    let h_finite := h2896
    let h_countable := h2897
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem fact1473 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact39 fact1465 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1474 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic43 _ _ _ fact1472 fact1473 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1475 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2903 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2904 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic41 _ _ _ fact11 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1476 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic42 _ _ _ fact1475 («conditional_rule.sum-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1477 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2909 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2910 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic44 _ _ _ fact272 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1478 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic42 _ _ _ fact1477 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1479 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1437 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1480 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic21 _ _ _ fact52 fact271 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1481 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic43 _ _ _ fact1479 fact1480 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1482 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic12 _ _ fact272 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1483 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2923 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2924 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic44 _ _ _ fact1482 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1484 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic42 _ _ _ fact1483 («conditional_rule.sum-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2929 : Nonempty (CofiniteTopology ℕ) := condition1083
  have _h2930 : Nonempty TopologyByExample.NatTopScottSpace := condition336
  propLogic45 _ _ _ _ _ fact10 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1486 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic42 _ _ _ fact1485 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1487 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1488 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h2937 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h2936 : T2Space TopologyByExample.OpenLongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact1487 h2937
    exact h2936
theorem fact1489 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1488 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact1490 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact1491 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic21 _ _ _ fact1488 fact1490 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact1492 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic21 _ _ _ fact1491 fact1490 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1493 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1492 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1494 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic95 _ _ _ _ fact1489 fact1493 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact1495 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact1449 fact181 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1496 : TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1494 fact1495 («conditional_rule.sum-core-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1497 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h2952 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2952
  have h2953 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2952
    exact (inferInstance))
  let : Nonempty Bool := h2953
  have h2951 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h2952
    let h_nonempty := h2953
    exact (inferInstance))
  exact h2951
theorem fact1498 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2954 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1497
  have _h2955 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic44 _ _ _ fact190 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1499 : ¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact1498 («conditional_rule.sum-d-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1500 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1488 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1501 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1500 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact1502 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic6 _ _ fact1501 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact1503 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact1438 fact218 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1504 : TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1502 fact1503 («conditional_rule.sum-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1505 : T0Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact1500 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1506 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact1505 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact1507 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic21 _ _ _ fact1479 fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1508 : T0Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1506 fact1507 («conditional_rule.sum-t0» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1509 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2978 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1497
  have _h2979 : Nonempty TopologyByExample.NatUpperSpace := condition156
  propLogic44 _ _ _ fact1280 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1510 : ¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact1509 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))
theorem fact1511 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1512 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h2987 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h2986 : T2Space TopologyByExample.LongRay := propLogic11 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact1511 h2987
    exact h2986
theorem fact1513 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact1514 : RegularSpace TopologyByExample.LongRay :=
  propLogic21 _ _ _ fact1512 fact1513 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact1515 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic21 _ _ _ fact1514 fact1513 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact1516 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact1515 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact1517 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1516 fact182 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1518 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact1519 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic12 _ _ fact1518 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact1520 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1519 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1521 : ¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact1520 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1522 : ¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact191 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1523 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact1524 : FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1523 fact199 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1525 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic4 _ _ fact1519 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact1526 : ¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact1525 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1527 : T1Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact1512 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact1528 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic6 _ _ fact1527 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact1529 : TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1528 fact219 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1530 : T0Space TopologyByExample.LongRay :=
  propLogic6 _ _ fact1527 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact1531 : T0Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1530 fact222 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1532 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact1281 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
theorem fact1533 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1534 : BaireSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact1533 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1535 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic96 _ _ fact1534 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1536 : BaireSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1315 fact1535 («conditional_rule.sum-baire» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1537 : TopologyByExample.KCSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1321 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.MetricFan)))
theorem fact1538 : TopologyByExample.CoherentSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact1537 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.MetricFan)))
theorem fact1539 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1540 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic97 _ _ _ _ _ _ _ _ _ _ fact1539 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1541 : TopologyByExample.CoherentSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1538 fact1540 («conditional_rule.sum-coherent» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1542 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact1543 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic4 _ _ fact1542 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact1544 : ¬(CompactSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic26 _ _ _ fact1543 («conditional_rule.sum-compact» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1545 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact1546 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact1547 : Countable (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact1546 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ArensFort)))
theorem fact1548 : Countable ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1545 fact1547 («conditional_rule.sum-countable» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1549 : T1Space TopologyByExample.ArensFort :=
  propLogic6 _ _ fact1539 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1550 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact1549 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1551 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1550 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1552 : TopologyByExample.DSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1329 fact1551 («conditional_rule.sum-d-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1553 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1554 : ¬(TopologyByExample.KCSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic31 _ _ _ fact1553 («conditional_rule.sum-kc-space» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1555 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact1550 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1556 : TopologyByExample.TDSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1340 fact1555 («conditional_rule.sum-t-d» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1557 : T0Space TopologyByExample.ArensFort :=
  propLogic11 _ _ fact1533 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1558 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact1557 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1559 : T0Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1343 fact1558 («conditional_rule.sum-t0» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1560 : T1Space ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1328 fact1550 («conditional_rule.sum-t1» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1561 : TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan :=
  propLogic11 _ _ fact1537 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.MetricFan)))
theorem fact1562 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ fact1539 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1563 : TopologyByExample.WellFilteredSpace ((TopologyByExample.MetricFan) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic46 _ _ _ fact1561 fact1562 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.MetricFan)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1564 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact273 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1565 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact279 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1566 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1565 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1567 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact284 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1568 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1567 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1569 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact1156 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1570 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1569 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1571 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact1157 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1572 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1571 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1573 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1161 fact313 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1574 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact306 fact1573 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1575 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1162 fact320 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1576 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact317 fact1575 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1577 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact324 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1578 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1577 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1579 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact328 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1580 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact332 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1581 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1582 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1175 fact339 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1583 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact305 fact1582 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1584 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic26 _ _ _ fact1176 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1584 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1586 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact348 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1587 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1586 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1588 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact353 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1589 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1588 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1590 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact359 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1591 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1590 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1592 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic40 _ _ _ fact272 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1593 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic46 _ _ _ fact1184 fact369 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1594 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic43 _ _ _ fact271 fact1593 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1595 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic31 _ _ _ fact375 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1596 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic42 _ _ _ fact1595 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1597 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic44 _ _ _ fact666 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1598 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic11 _ _ fact179 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1599 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact1598 fact667 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1600 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact1275 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1601 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic11 _ _ fact1598 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1602 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact1601 fact668 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1603 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1604 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact1603 fact675 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1605 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact171 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1606 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact1605 fact677 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1607 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact181 fact678 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1608 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact190 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1609 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic44 _ _ _ fact665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1610 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact1277 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1611 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact180 fact669 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1612 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1613 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact1612 fact684 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1614 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact215 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1615 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic44 _ _ _ fact686 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1616 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic65 _ _ _ fact213 fact680 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1617 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact1280 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1618 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact1282 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1619 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact214 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1620 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic41 _ _ _ fact1285 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1621 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1622 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic11 _ _ fact1621 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact1623 : T2Space ℕ :=
  propLogic11 _ _ fact1622 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact1624 : TopologyByExample.KCSpace ℕ :=
  propLogic6 _ _ fact1623 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact1625 : LocallyConnectedSpace ℕ :=
  propLogic11 _ _ fact1621 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact1626 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact1627 : LocallyCompactSpace ℕ :=
  propLogic36 _ _ _ fact1625 fact1626 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact1628 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic6 _ _ fact1627 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact1629 : TopologyByExample.CoreCompactSpace (OnePoint ℕ) :=
  propLogic95 _ _ _ _ fact1624 fact1628 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact1630 : TopologyByExample.CoreCompactSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1629 fact1628 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1631 : TopologyByExample.CoreCompactSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ fact1630 fact242 («conditional_rule.sum-core-compact» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1632 : Countable ℕ :=
  have h3203 : Countable ℕ := inferInstance
  let : Countable ℕ := h3203
  (by
    let X := ℕ
    let h_countable := h3203
    exact (inferInstance))
theorem fact1633 : Countable (OnePoint ℕ) :=
  propLogic1 _ _ fact1632 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact1634 : Countable (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1633 fact1632 («conditional_rule.sum-countable» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1635 : Countable ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ fact1634 fact244 («conditional_rule.sum-countable» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1636 : ¬(TopologyByExample.DSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic44 _ _ _ fact246 («conditional_rule.sum-d-space» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1637 : ¬(TopologyByExample.TDSpace ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic44 _ _ _ fact264 («conditional_rule.sum-t-d» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1638 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic11 _ _ fact1621 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1639 : T0Space ℕ :=
  propLogic11 _ _ fact1638 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1640 : T0Space (OnePoint ℕ) :=
  propLogic1 _ _ fact1639 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact1641 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic98 _ _ _ fact1640 fact1639 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
theorem fact1642 : T0Space ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic65 _ _ _ fact1641 fact248 («conditional_rule.sum-t0» (X := (OnePoint ℕ ⊕ ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1643 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact882 fact1097 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1644 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact885 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1645 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact887 fact1100 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1646 : FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact892 fact1105 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1647 : SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact898 fact1113 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1648 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact901 fact1117 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1649 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact903 fact1118 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1650 : ¬(T1Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1120 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1651 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1275 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1652 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic42 _ _ _ fact1651 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1653 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1654 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic42 _ _ _ fact1653 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1655 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic40 _ _ _ fact389 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1656 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact779 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1657 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact172 fact1656 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1658 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact394 fact1657 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1659 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact181 fact1362 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1660 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact403 fact1659 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1661 : Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact209 fact1414 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1662 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact407 fact1661 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1663 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ fact401 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1664 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact198 fact798 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1665 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1663 fact1664 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1666 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact180 fact1361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1667 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact402 fact1666 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1668 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ fact401 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1669 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic11 _ _ fact1668 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1670 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact1671 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic34 _ _ _ fact1669 fact1670 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1672 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1612 fact810 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1673 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1671 fact1672 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1674 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic34 _ _ _ fact407 fact1663 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1675 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact210 fact797 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1676 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact1674 fact1675 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1677 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact213 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1678 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic43 _ _ _ fact439 fact1677 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1679 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1680 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic73 _ _ _ _ fact821 fact795 fact1679 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1681 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1682 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1683 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic4 _ _ fact1682 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1684 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1683 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1685 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1686 : TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1685 fact1009 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1687 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1011 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1688 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1689 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1688 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1690 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1682 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1691 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic11 _ _ fact1685 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1692 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact1691 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1693 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1692 fact1015 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1694 : ¬(Countable ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1017 («conditional_rule.sum-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1695 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1018 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1696 : ¬(Finite ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1021 («conditional_rule.sum-finite» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1697 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact796 fact1023 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1698 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1691 fact1026 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1699 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1028 («conditional_rule.sum-noetherian» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1700 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1029 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1701 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1030 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1702 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1031 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1703 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1704 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1703 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1705 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact821 fact1033 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1706 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1037 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1707 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1708 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1683 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1709 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1710 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1709 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1711 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic44 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1712 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1688 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1713 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1682 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1714 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1692 fact1362 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1715 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1691 fact1361 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1716 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic41 _ _ _ fact1703 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1717 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact561 fact1399 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1718 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
theorem fact1719 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact438 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1720 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1721 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic11 _ _ fact1720 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1722 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1723 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic34 _ _ _ fact1720 fact1722 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1724 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic11 _ _ fact1723 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1725 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h3369 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h3369
theorem fact1726 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h3368 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  have _h3370 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1725
  propLogic74 _ _ _ _ _ _ _ fact1719 fact1721 fact1724 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1727 : BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic43 _ _ _ fact1718 fact1726 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1728 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic46 _ _ _ fact1717 fact1727 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1729 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact568 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1730 : ¬(CompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic26 _ _ _ fact1729 («conditional_rule.sum-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1731 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact574 fact1411 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1732 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1733 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1732 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1734 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic11 _ _ fact1733 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1735 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1734 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1736 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1721 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1737 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact403 fact1736 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1738 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic43 _ _ _ fact1735 fact1737 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1739 : TopologyByExample.CoreCompactSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic46 _ _ _ fact1731 fact1738 («conditional_rule.sum-core-compact» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1740 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1741 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic31 _ _ _ fact1740 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1742 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic26 _ _ _ fact1741 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1743 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1744 : ¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1743 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1745 : ¬(FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1744 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1746 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact581 fact1423 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1747 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1748 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic34 _ _ _ fact1720 fact1722 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1749 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic81 _ _ _ _ _ fact1671 fact1748 fact403 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1750 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic43 _ _ _ fact1747 fact1749 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1751 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic46 _ _ _ fact1746 fact1750 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1752 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic26 _ _ _ fact582 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1753 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic26 _ _ _ fact1752 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1754 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic46 _ _ _ fact584 fact1429 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1755 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1756 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1757 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact439 fact1756 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1758 : T0Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic43 _ _ _ fact1755 fact1757 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1759 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic46 _ _ _ fact1754 fact1758 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1760 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1150 fact1356 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1761 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic46 _ _ _ fact1399 fact1726 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1762 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic65 _ _ _ fact1760 fact1761 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1763 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h3433 : Nonempty TopologyByExample.PosetTwoZeros := condition390
  have _h3434 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1725
  propLogic99 _ _ _ _ _ fact389 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1764 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic31 _ _ _ fact1763 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1765 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic44 _ _ _ fact1764 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1766 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1740 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1767 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic44 _ _ _ fact1766 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1768 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1167 fact798 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1769 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1770 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1769 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1771 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact1663 fact1770 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1772 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic46 _ _ _ fact1418 fact1771 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1773 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic65 _ _ _ fact1768 fact1772 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1774 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1177 fact810 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1775 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic46 _ _ _ fact1423 fact1749 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1776 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic65 _ _ _ fact1774 fact1775 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1777 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact1180 fact797 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1778 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact1674 fact1769 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1779 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic46 _ _ _ fact1426 fact1778 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1780 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic65 _ _ _ fact1777 fact1779 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1781 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic35 _ _ _ fact1429 fact1740 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1782 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic4 _ _ fact1781 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1783 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1782 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1784 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic44 _ _ _ fact1783 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1785 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic65 _ _ _ fact366 fact832 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1786 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic46 _ _ _ fact1429 fact1757 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1787 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic65 _ _ _ fact1785 fact1786 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1788 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic26 _ _ _ fact1781 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1789 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic44 _ _ _ fact1788 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1790 : TopologyByExample.CoreCompactSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic65 _ _ _ fact1631 fact312 («conditional_rule.sum-core-compact» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1791 : Countable (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic65 _ _ _ fact1635 fact319 («conditional_rule.sum-countable» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1792 : ¬(TopologyByExample.DSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic41 _ _ _ fact1636 («conditional_rule.sum-d-space» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1793 : ¬(TopologyByExample.TDSpace (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic41 _ _ _ fact1637 («conditional_rule.sum-t-d» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1794 : T0Space (((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic65 _ _ _ fact1642 fact368 («conditional_rule.sum-t0» (X := ((OnePoint ℕ ⊕ ℕ) ⊕ (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1795 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic40 _ _ _ fact1353 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1796 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1156 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1797 : ¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic42 _ _ _ fact1157 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1798 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1362 fact1161 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1799 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1414 fact1162 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1800 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact798 fact1168 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1801 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact1361 fact1175 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1802 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact810 fact1179 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1803 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact797 fact1181 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1804 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic43 _ _ _ fact832 fact1184 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1805 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1732 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1806 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1807 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic21 _ _ _ fact394 fact1806 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1808 : CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic43 _ _ _ fact1805 fact1807 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1809 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic12 _ _ fact1743 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1810 : ¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic40 _ _ _ fact1809 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1811 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
theorem fact1812 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1811 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
theorem fact1813 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1812 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
theorem fact1814 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
theorem fact1815 : T1Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1814 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
theorem fact1816 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1815 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
theorem fact1817 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic27 _ _ _ fact1816 fact1813 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1818 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1817 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
theorem fact1819 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1820 : Nonempty TopologyByExample.Tangora := by
  have h3537 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h3537
theorem fact1821 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h3538 : Nonempty TopologyByExample.Tangora := condition1820
  propLogic4 _ _ fact1819 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
theorem fact1822 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
theorem fact1823 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic100 _ _ fact1822 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1824 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
theorem fact1825 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
theorem fact1826 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1825 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
theorem fact1827 : T25Space TopologyByExample.Tangora :=
  propLogic11 _ _ fact1826 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
theorem fact1828 : T2Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1827 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
theorem fact1829 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1828 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
theorem fact1830 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1829 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
theorem fact1831 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
theorem fact1832 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1831 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
theorem fact1833 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1832 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
theorem fact1834 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
theorem fact1835 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1834 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
theorem fact1836 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1835 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1837 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1836 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
theorem fact1838 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic23 _ _ _ fact1829 fact1837 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
theorem fact1839 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
theorem fact1840 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1828 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
theorem fact1841 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic35 _ _ _ fact1828 fact1835 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1842 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic4 _ _ fact1841 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1843 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic20 _ _ _ fact1840 fact1842 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1844 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1823 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
theorem fact1845 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic100 _ _ fact1824 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1846 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic6 _ _ fact1815 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1847 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h3580 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h3579 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic68 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact1839 fact1811 h3580
  exact h3579
theorem fact1848 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic5 _ _ _ fact1815 fact1847 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
theorem fact1849 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
theorem fact1850 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1845 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
theorem fact1851 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1833 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.Tangora)))
theorem fact1852 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic27 _ _ _ fact1816 fact1813 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1853 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic12 _ _ fact1850 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
theorem fact1854 : T0Space TopologyByExample.Tangora :=
  propLogic6 _ _ fact1815 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
theorem fact1855 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic11 _ _ fact1829 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
theorem fact1856 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact1857 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic12 _ _ fact167 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1858 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic19 _ _ _ fact184 fact1856 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact1859 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic19 _ _ _ fact177 fact152 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1860 : BaireSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1861 : TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1862 : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_weaklyLocallyCompactSpace
theorem fact1863 : ¬(CompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1862 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1864 : ¬(LocallyCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1862 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1865 : ¬(PrespectralSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1864 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1866 : Countable TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1867 : T1Space TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1868 : TopologyByExample.DSpace TopologyByExample.UltrafilterCofinite :=
  propLogic6 _ _ fact1867 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1869 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic101 _ _ _ _ _ fact1866 fact1861 fact1868 fact1864 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1870 : ¬(DiscreteTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1862 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1871 : ¬(Finite TopologyByExample.UltrafilterCofinite) :=
  propLogic12 _ _ fact1863 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1872 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_wellFilteredSpace
theorem fact1873 : ¬(TopologyByExample.KCSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1872 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1874 : ¬(T2Space TopologyByExample.UltrafilterCofinite) :=
  propLogic12 _ _ fact1873 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1875 : ¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic102 _ _ _ _ _ fact1867 fact1861 fact1860 fact1874 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1876 : ¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic4 _ _ fact1872 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1877 : T0Space TopologyByExample.UltrafilterCofinite :=
  propLogic6 _ _ fact1867 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1878 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1879 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1880 : TopologyByExample.CountableDimensionalSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic11 _ _ fact1879 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1881 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1882 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact1883 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic12 _ _ fact1882 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1884 : ¬(BaireSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic103 _ _ _ _ _ fact1878 fact1880 fact1881 fact1883 (fun _ _ _ _ ↦ «conditional_rule.baire-hyperconnected-countable-dimensional-t1-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1885 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact1886 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1885 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1887 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact1888 : TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic11 _ _ fact1885 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1889 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact1890 : ¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic63 _ _ _ _ fact1879 fact1888 fact1889 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1891 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic20 _ _ _ fact1888 fact1890 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1892 : TopologyByExample.DSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1881 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1893 : ¬(SecondCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic12 _ _ fact1889 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1894 : ¬(TopologyByExample.SoberSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic62 _ _ _ _ fact1878 fact1881 fact1883 (fun _ _ _ ↦ «conditional_rule.hyperconnected-t1-sober-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1895 : TopologyByExample.TDSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1881 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1896 : T0Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic6 _ _ fact1881 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact1897 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic13 _ _ _ fact1878 fact1883 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
