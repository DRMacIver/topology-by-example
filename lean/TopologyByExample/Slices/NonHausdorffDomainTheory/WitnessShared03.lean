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
public import TopologyByExample.Operators.SmythPowerdomain
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArensFort
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofinitePointExamples
import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.ManyChainsTop
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.OpcRationals
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UltrafilterCofinite
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Morita.Balogh.Basic
import TopologyByExample.Theorems.Morita.Balogh.Omega1Top
import TopologyByExample.Theorems.Morita.Balogh.Setup
import TopologyByExample.Theorems.Morita.BingH
import TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
import TopologyByExample.Theorems.Morita.MichaelType
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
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
Generated shared intermediate witness facts (shard 03).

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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : T1Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact0 («conditional_rule.alexandroff-duplicate-t1» (X := (CofiniteTopology ℕ)))
theorem fact2 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact3 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact4 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact3 («conditional_rule.alexandroff-duplicate-discrete» (X := (CofiniteTopology ℕ)))
theorem fact5 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic16 _ _ _ fact1 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact6 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact7 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact8 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact9 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact8 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (CofiniteTopology ℕ)))
theorem fact10 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic35 _ _ _ fact6 fact9 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact11 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact12 : BaireSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (CofiniteTopology ℕ)))
theorem fact13 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h26 : Countable ℕ := inferInstance
  let : Countable ℕ := h26
  (by
    let X := ℕ
    let h_countable := h26
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact14 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact13 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact15 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h29 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h29
  (by
    let X := ℕ
    let h_infinite := h29
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact16 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic37 _ _ _ fact14 fact15 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact17 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic125 _ _ _ fact0 fact16 («conditional_rule.alexandroff-duplicate-coherent-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact18 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact19 : CompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact18 («conditional_rule.alexandroff-duplicate-compact» (X := (CofiniteTopology ℕ)))
theorem fact20 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact21 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact20 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact22 : PrespectralSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact21 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact23 : Countable (CofiniteTopology ℕ) :=
  have h42 : Countable ℕ := inferInstance
  let : Countable ℕ := h42
  (by
    let X := ℕ
    let h_countable := h42
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h45 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h45
  (by
    let X := ℕ
    let h_infinite := h45
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition25 : Nonempty (CofiniteTopology ℕ) := by
  have h47 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h47
  have h46 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h47
    exact (inferInstance))
  exact h46
theorem fact26 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h48 : Nonempty (CofiniteTopology ℕ) := condition25
  propLogic54 _ _ _ _ _ _ fact18 fact13 fact0 fact24 fact2 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact27 : ¬(CompletelyRegularSpace (CofiniteTopology ℕ)) :=
  propLogic4 _ _ _ fact23 fact26 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact28 : ¬(CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact27 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (CofiniteTopology ℕ)))
theorem fact29 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic10 _ _ fact21 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact30 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact29 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact31 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact30 («conditional_rule.alexandroff-duplicate-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact32 : Countable (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact23 («conditional_rule.alexandroff-duplicate-countable» (X := (CofiniteTopology ℕ)))
theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic3 _ _ fact33 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact35 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact36 : ¬(Finite (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact35 («conditional_rule.alexandroff-duplicate-finite» (X := (CofiniteTopology ℕ)))
theorem fact37 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic126 _ _ _ fact0 fact14 («conditional_rule.alexandroff-duplicate-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact38 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact39 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact38 («conditional_rule.alexandroff-duplicate-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact40 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact29 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact41 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact17 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact42 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic6 _ _ fact1 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact43 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic22 _ _ _ fact42 fact5 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact44 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic44 _ _ _ fact32 fact37 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact45 : T0Space (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact46 : T0Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact45 («conditional_rule.alexandroff-duplicate-t0» (X := (CofiniteTopology ℕ)))
theorem fact47 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact15 («conditional_rule.alexandroff-duplicate-t2» (X := (CofiniteTopology ℕ)))
theorem fact48 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic21 _ _ fact7 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact49 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact50 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact51 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
theorem fact52 : ¬(AlexandrovDiscrete TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact53 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact54 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact55 : ¬(TopologyByExample.CSpace TopologyByExample.ArensSpace) :=
  propLogic4 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact56 : ¬(TopologyByExample.BSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.ArensSpace)))
theorem fact57 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact58 : BaireSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensSpace)))
theorem fact59 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact60 : T0Space TopologyByExample.ArensSpace :=
  propLogic10 _ _ fact57 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact61 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic34 _ _ _ fact59 fact60 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact62 : T2Space TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact63 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact64 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact63 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact65 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact66 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact65 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact67 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h118 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h115 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic45 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact66 fact51 h118
  exact h115
theorem fact68 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic127 _ _ _ _ fact62 fact53 fact67 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact69 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic128 _ _ _ _ fact53 fact62 fact54 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact70 : ¬(PrespectralSpace TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact71 : TopologyByExample.SoberSpace TopologyByExample.ArensSpace :=
  propLogic71 _ _ _ fact57 fact60 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.ArensSpace)))
theorem fact72 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensSpace) :=
  propLogic17 _ _ _ fact71 fact69 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact73 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensSpace :=
  propLogic10 _ _ fact71 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.ArensSpace)))
theorem fact74 : TopologyByExample.DSpace TopologyByExample.ArensSpace :=
  propLogic23 _ _ _ fact60 fact73 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.ArensSpace)))
theorem fact75 : ¬(Finite TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact76 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ArensSpace)))
theorem fact77 : T1Space TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact78 : TopologyByExample.TDSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ fact77 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ArensSpace)))
theorem fact79 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensSpace) :=
  propLogic22 _ _ _ fact78 fact52 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ArensSpace)))
theorem fact80 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_coreCompact
theorem fact81 : ¬(LocallyCompactSpace TopologyByExample.BranchingChains.Point) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact82 : ¬(AlexandrovDiscrete TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact83 : ¬(TopologyByExample.CSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact84 : ¬(TopologyByExample.BSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact85 : ¬(BaireSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_baire
theorem fact86 : TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact87 : ¬(CompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_compact
theorem fact88 : ¬(PrespectralSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact89 : Countable TopologyByExample.BranchingChains.Point := inferInstance
theorem fact90 : TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact91 : T0Space TopologyByExample.BranchingChains.Point :=
  propLogic10 _ _ fact90 (fun _ ↦ «conditional_rule.sober-implies-t0» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact92 : TopologyByExample.WellFilteredSpace TopologyByExample.BranchingChains.Point :=
  propLogic10 _ _ fact90 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact93 : TopologyByExample.DSpace TopologyByExample.BranchingChains.Point :=
  propLogic23 _ _ _ fact91 fact92 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact94 : ¬(Finite TopologyByExample.BranchingChains.Point) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact95 : TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact96 : ¬(FirstCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic128 _ _ _ _ fact89 fact95 fact81 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact97 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.BranchingChains.Point) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact98 : ¬(SecondCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact99 : ¬(TopologyByExample.TDSpace TopologyByExample.BranchingChains.Point) :=
  propLogic15 _ _ _ fact95 fact82 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact100 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact101 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact102 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact101 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact103 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic16 _ _ _ fact100 fact102 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact104 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact105 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact104 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact106 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact107 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact106 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact108 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact109 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic10 _ _ fact108 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact110 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic23 _ _ _ fact107 fact109 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact111 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact112 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact113 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact107 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact114 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact115 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact116 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact114 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact117 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact118 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact119 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact111 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact120 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact121 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact122 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact123 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic6 _ _ fact100 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact124 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact125 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic5 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact126 : Countable ℚ := inferInstance
theorem fact127 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact128 : FirstCountableTopology ℚ :=
  propLogic6 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact129 : SecondCountableTopology ℚ :=
  propLogic44 _ _ _ fact126 fact128 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact130 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ fact129 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact131 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact132 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic88 _ _ _ _ fact125 fact130 fact131 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact133 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact132 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact134 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic14 _ _ fact133 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition135 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h212 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h212
theorem fact136 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h213 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition135
  propLogic28 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact137 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic14 _ _ fact136 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact138 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact139 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact138 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact140 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact141 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact142 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact141 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact143 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact142 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact144 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact145 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact140 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact146 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact145 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact147 : T2Space ℚ :=
  propLogic10 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact148 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic86 _ _ fact147 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact149 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact148 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact150 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact149 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact151 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact152 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact151 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact153 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact154 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact153 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact155 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact154 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact156 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact157 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact156 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact158 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact138 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact159 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact158 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact160 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact131 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact161 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact160 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact162 : RegularSpace ℚ :=
  propLogic10 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact163 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic87 _ _ _ fact147 fact162 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact164 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic10 _ _ fact163 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact165 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic23 _ _ _ fact125 fact164 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact166 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact165 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact167 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact166 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact168 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact169 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact170 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact169 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact171 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact170 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact172 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ fact130 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact173 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact172 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact174 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact173 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact175 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact176 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact175 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact177 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact176 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact178 : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact179 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic49 _ _ fact127 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact180 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic15 _ _ _ fact179 fact132 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact181 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact180 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact182 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact181 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact183 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic3 _ _ fact182 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact184 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic3 _ _ fact183 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact185 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact186 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact139 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact187 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic8 _ _ fact186 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact188 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact179 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact189 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic98 _ _ _ fact188 fact166 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact190 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact163 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact191 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact190 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact192 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact125 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact193 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact192 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact194 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ _ fact156 fact137 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact195 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact164 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact196 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic2 _ _ fact195 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact197 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic37 _ _ _ fact157 fact178 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact198 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic14 _ _ fact132 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact199 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact141 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact200 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact201 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact140 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact202 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact148 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact203 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact168 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact204 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact153 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact205 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact138 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact206 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact131 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact207 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact165 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact208 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact209 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h355 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition135
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact210 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact139 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact175 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact212 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic98 _ _ _ fact179 fact165 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact213 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact163 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact214 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic8 _ _ fact180 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact215 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact125 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact216 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h370 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition135
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact217 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h373 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition135
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact218 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact164 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact219 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h378 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition135
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact220 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact221 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact220 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition222 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h385 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition223 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h387 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h387
theorem fact224 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h386 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h388 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact221 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact225 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact224 («conditional_rule.sum-alexandrov» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact226 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact225 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact227 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact228 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact227 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact229 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h397 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h398 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact228 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact230 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact229 («conditional_rule.sum-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact231 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact230 («conditional_rule.closed-extension-b-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact232 : BaireSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact233 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h407 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h408 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact227 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact234 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact233 («conditional_rule.sum-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact235 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact234 («conditional_rule.closed-extension-c-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact236 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact237 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact238 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact239 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact240 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic6 _ _ fact239 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact241 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact236 fact240 («conditional_rule.sum-coherent» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact242 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact241 («conditional_rule.closed-extension-coherent» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact243 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h423 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h423
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact244 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact237 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact245 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact246 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact244 fact245 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact247 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact243 fact246 («conditional_rule.sum-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact248 : CompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact247 («conditional_rule.closed-extension-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact249 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact250 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact249 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact251 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact250 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact252 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact253 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic10 _ _ fact252 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact254 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact255 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact256 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact255 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact257 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact256 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact258 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact257 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact259 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact254 fact258 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact260 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact251 fact259 («conditional_rule.sum-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact261 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact262 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact263 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h458 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h458
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h458
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact264 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic38 _ _ _ _ fact262 fact249 fact263 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact265 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact266 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact267 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact265 fact266 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact268 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact264 fact267 («conditional_rule.sum-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact269 : Countable (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact268 («conditional_rule.closed-extension-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact270 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact271 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact270 («conditional_rule.sum-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact272 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact271 («conditional_rule.closed-extension-d-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact273 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h472 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h472
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact274 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact262 fact273 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact275 : ¬(Finite ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact274 («conditional_rule.sum-finite» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact276 : ¬(Finite (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact275 («conditional_rule.closed-extension-finite» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact277 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h479 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic14 _ _ fact220 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact278 : ¬(FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact277 («conditional_rule.sum-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact279 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact278 («conditional_rule.closed-extension-first-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition280 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h486 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h487 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h486
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h487
  have h485 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h486
    let h_nonempty := h487
    exact (inferInstance))
  exact h485
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition281 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := by
  have h488 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition280
  let : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := h488
  have h484 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h484
theorem fact282 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h489 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition281
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact283 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact253 fact257 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact284 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact250 fact283 («conditional_rule.sum-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact285 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact284 («conditional_rule.closed-extension-locally-compact» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact286 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact287 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact286 («conditional_rule.sum-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact287 («conditional_rule.closed-extension-noetherian» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact289 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact290 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact289 («conditional_rule.sum-scott» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact291 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic29 _ _ _ fact290 («conditional_rule.closed-extension-scott» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact292 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact293 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h510 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic14 _ _ fact292 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact294 : ¬(SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact293 («conditional_rule.sum-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact295 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact294 («conditional_rule.closed-extension-second-countable» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact296 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic11 _ _ _ fact262 fact270 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact297 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact298 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact297 («conditional_rule.sum-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact299 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact298 («conditional_rule.closed-extension-sober» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact300 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact301 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h525 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h526 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic32 _ _ _ fact300 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact302 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact301 («conditional_rule.sum-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact303 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact302 («conditional_rule.closed-extension-t-d» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact304 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact305 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact306 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact307 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact305 fact306 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact308 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact262 fact307 («conditional_rule.sum-t0» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact309 : T0Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact308 («conditional_rule.closed-extension-t0» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact310 : ¬(T1Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h539 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition281
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact311 : ¬(T2Space (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h542 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition281
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact312 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact296 («conditional_rule.sum-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact313 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact312 («conditional_rule.closed-extension-well-filtered» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact314 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h549 : Nonempty ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) := condition281
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)))))
theorem fact315 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact316 : T2Space ℝ :=
  propLogic10 _ _ fact315 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact317 : T1Space ℝ :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact318 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact319 : PreconnectedSpace ℝ :=
  propLogic6 _ _ fact318 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact320 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition321 : Nonempty ℝ := by
  have h563 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h563
theorem fact322 : ¬(Subsingleton ℝ) :=
  have _h564 : Nonempty ℝ := condition321
  propLogic3 _ _ fact320 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact323 : ¬(DiscreteTopology ℝ) :=
  propLogic51 _ _ _ fact319 fact322 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact324 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic16 _ _ _ fact317 fact323 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact325 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h568 : Nonempty ℝ := condition321
  have _h569 : Nonempty ℝ := condition321
  propLogic93 _ _ fact324 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact326 : ¬(AlexandrovDiscrete ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact325 («conditional_rule.sum-alexandrov» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact327 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic20 _ _ fact326 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact328 : TopologyByExample.KCSpace ℝ :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact329 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact330 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact331 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic37 _ _ _ fact319 fact330 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact332 : ¬(PrespectralSpace ℝ) :=
  propLogic4 _ _ _ fact328 fact331 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact333 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic1 _ _ fact332 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact334 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h586 : Nonempty ℝ := condition321
  have _h587 : Nonempty ℝ := condition321
  propLogic93 _ _ fact333 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact335 : ¬(TopologyByExample.BSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact334 («conditional_rule.sum-b-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact336 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact335 («conditional_rule.closed-extension-b-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact337 : BaireSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact338 : TopologyByExample.TDSpace ℝ :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact339 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic22 _ _ _ fact338 fact324 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact340 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h600 : Nonempty ℝ := condition321
  have _h601 : Nonempty ℝ := condition321
  propLogic93 _ _ fact339 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact341 : ¬(TopologyByExample.CSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact340 («conditional_rule.sum-c-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact342 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact341 («conditional_rule.closed-extension-c-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition343 : Nonempty (CofiniteTopology ℝ) := by
  have h609 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h610 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h609
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h610
  have h611 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h609
    let h_uncountable := h610
    exact (inferInstance))
  let : Infinite ℝ := h611
  have h608 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h609
    let h_uncountable := h610
    let h_infinite := h611
    exact (inferInstance))
  exact h608
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition344 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h613 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h613
theorem fact345 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h612 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h614 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic64 _ _ _ _ _ fact111 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact346 : ¬(TopologyByExample.CoherentSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact345 («conditional_rule.sum-coherent» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact347 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact346 («conditional_rule.closed-extension-coherent» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact348 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h621 : Nonempty ℝ := condition321
  have _h622 : Nonempty ℝ := condition321
  propLogic93 _ _ fact329 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact349 : ¬(CompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact348 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact350 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact349 («conditional_rule.closed-extension-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact351 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h629 : Nonempty ℝ := condition321
  have _h630 : Nonempty ℝ := condition321
  propLogic93 _ _ fact332 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact352 : ¬(PrespectralSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact351 («conditional_rule.sum-compact-open-basis» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact353 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact352 («conditional_rule.closed-extension-compact-open-basis» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact354 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact355 : LocallyCompactSpace ℝ :=
  propLogic44 _ _ _ fact319 fact354 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact356 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic6 _ _ fact355 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact357 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact356 fact356 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact358 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact359 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact358 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact360 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic10 _ _ fact359 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact361 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact360 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact362 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact361 fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact363 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic24 _ _ _ fact357 fact362 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact364 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ fact363 («conditional_rule.closed-extension-core-compact» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact365 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact366 : ¬(Countable ℝ) :=
  propLogic51 _ _ _ fact365 fact322 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact367 : ¬(Countable (ℝ × ℝ)) :=
  have _h657 : Nonempty ℝ := condition321
  have _h658 : Nonempty ℝ := condition321
  propLogic93 _ _ fact366 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact368 : ¬(Countable ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact367 («conditional_rule.sum-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact369 : ¬(Countable (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact368 («conditional_rule.closed-extension-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact370 : TopologyByExample.DSpace ℝ :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact371 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact370 fact370 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact372 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact373 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact374 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact373 fact115 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact375 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic24 _ _ _ fact371 fact374 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact376 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ fact375 («conditional_rule.closed-extension-d-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact377 : ¬(Finite ℝ) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact378 : ¬(Finite (ℝ × ℝ)) :=
  have _h680 : Nonempty ℝ := condition321
  have _h681 : Nonempty ℝ := condition321
  propLogic93 _ _ fact377 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact379 : ¬(Finite ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact378 («conditional_rule.sum-finite» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact380 : ¬(Finite (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact379 («conditional_rule.closed-extension-finite» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact381 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h689 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h690 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h689
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h690
  (by
    let X := ℝ
    let h_continuum := h689
    let h_uncountable := h690
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact382 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h691 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic14 _ _ fact381 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact383 : ¬(FirstCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact382 («conditional_rule.sum-first-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact384 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact383 («conditional_rule.closed-extension-first-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition385 : Nonempty (ℝ × ℝ) := by
  have h698 : Nonempty ℝ := condition321
  let : Nonempty ℝ := h698
  have h699 : Nonempty ℝ := condition321
  let : Nonempty ℝ := h699
  have h697 : Nonempty (ℝ × ℝ) := inferInstance
  exact h697
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition386 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h700 : Nonempty (ℝ × ℝ) := condition385
  let : Nonempty (ℝ × ℝ) := h700
  have h696 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h696
theorem fact387 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h701 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition386
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact388 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic3 _ _ fact329 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact389 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h708 : Nonempty ℝ := condition321
  have _h709 : Nonempty ℝ := condition321
  propLogic93 _ _ fact388 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact390 : ¬(TopologicalSpace.NoetherianSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact389 («conditional_rule.sum-noetherian» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact391 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact390 («conditional_rule.closed-extension-noetherian» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact392 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic22 _ _ _ fact338 fact324 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact393 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h718 : Nonempty ℝ := condition321
  have _h719 : Nonempty ℝ := condition321
  propLogic123 _ _ _ fact392 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact394 : ¬(TopologyByExample.ScottTopologySpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic19 _ _ _ fact393 («conditional_rule.sum-scott» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact395 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic29 _ _ _ fact394 («conditional_rule.closed-extension-scott» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact396 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic3 _ _ fact381 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact397 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h728 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic14 _ _ fact396 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact398 : ¬(SecondCountableTopology ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact397 («conditional_rule.sum-second-countable» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact399 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact398 («conditional_rule.closed-extension-second-countable» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact400 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact401 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact400 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact402 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h737 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h738 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact401 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact403 : ¬(TopologyByExample.SoberSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact402 («conditional_rule.sum-sober» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact404 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact403 («conditional_rule.closed-extension-sober» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact405 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact338 fact338 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact406 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact407 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact406 fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact408 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic24 _ _ _ fact405 fact407 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact409 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ fact408 («conditional_rule.closed-extension-t-d» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact410 : T0Space ℝ :=
  propLogic6 _ _ fact317 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact411 : T0Space (ℝ × ℝ) :=
  propLogic90 _ _ fact410 fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact412 : T0Space (CofiniteTopology ℝ) :=
  propLogic6 _ _ fact372 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact413 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact412 fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact414 : T0Space ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic24 _ _ _ fact411 fact413 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact415 : T0Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic25 _ _ fact414 («conditional_rule.closed-extension-t0» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact416 : ¬(T1Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h765 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition386
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact417 : ¬(T2Space (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h768 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition386
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact418 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h773 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h774 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic33 _ _ _ _ _ fact400 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact419 : ¬(TopologyByExample.WellFilteredSpace ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ _ fact418 («conditional_rule.sum-well-filtered» (X := (ℝ × ℝ)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  propLogic21 _ _ fact419 («conditional_rule.closed-extension-well-filtered» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact421 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h779 : Nonempty ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) := condition386
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((ℝ × ℝ) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)))))
theorem fact422 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h787 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h787
  (by
    let X := ℕ
    let h_infinite := h787
    exact (inferInstance))
theorem fact423 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h789 : Countable ℕ := inferInstance
  let : Countable ℕ := h789
  have h790 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h790
  (by
    let X := ℕ
    let h_countable := h789
    let h_infinite := h790
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact424 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic26 _ _ _ fact422 fact423 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact425 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact424 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact426 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h793 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h794 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact425 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact427 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact426 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact428 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact427 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact429 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact430 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic35 _ _ _ fact429 fact8 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact431 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact432 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h807 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h808 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact431 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact433 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact432 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact434 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact433 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact435 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact436 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h817 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h818 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact430 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact437 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact436 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact438 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact437 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact439 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact440 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic19 _ _ _ fact439 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact441 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact440 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact442 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact443 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact18 fact245 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact444 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact442 fact443 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact445 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact444 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact446 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact447 : ¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic19 _ _ _ fact446 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact448 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact447 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact449 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact450 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact449 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact451 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact30 fact258 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact452 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact450 fact451 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact453 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact452 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact454 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact455 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact454 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact456 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact457 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic26 _ _ _ fact455 fact456 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact458 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic19 _ _ _ fact457 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact459 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact458 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact460 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact461 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact462 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact463 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact429 fact462 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact464 : TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact461 fact463 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact465 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact464 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact466 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h863 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h864 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact35 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact467 : ¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact466 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact468 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact467 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact469 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact470 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic6 _ _ fact469 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact471 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic27 _ _ _ fact266 fact256 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact472 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact471 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact473 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact14 fact472 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact474 : FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact470 fact473 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact475 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact474 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition476 : Nonempty TopologyByExample.Telophase := by
  have h882 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h882
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition477 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h883 : Nonempty TopologyByExample.Telophase := condition476
  let : Nonempty TopologyByExample.Telophase := h883
  have h881 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h881
theorem fact478 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h884 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition477
  propLogic28 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact479 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact439 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact480 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic19 _ _ _ fact479 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact481 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact480 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact482 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic75 _ _ _ _ fact21 fact429 fact8 (fun _ _ _ ↦ «conditional_rule.compact-open-basis-scott-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact483 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h897 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h898 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic33 _ _ _ _ _ fact482 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact484 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact483 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact485 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic29 _ _ _ fact484 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact486 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact13 fact471 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact487 : SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact469 fact486 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact488 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact487 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact489 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h911 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h912 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic30 _ _ _ fact8 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact490 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact489 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact491 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact490 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact492 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h919 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h920 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic32 _ _ _ fact300 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact493 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact492 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact494 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact493 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact495 : T0Space TopologyByExample.Telophase :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact496 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic23 _ _ _ fact45 fact306 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact497 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic24 _ _ _ fact495 fact496 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact498 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic25 _ _ fact497 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact499 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h933 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition477
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact500 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h936 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition477
  propLogic28 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact501 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h941 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h942 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic33 _ _ _ _ _ fact7 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact502 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic31 _ _ _ fact501 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact503 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic21 _ _ fact502 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact504 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h947 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition477
  propLogic28 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact505 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact506 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic10 _ _ fact505 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact507 : BaireSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact506 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact508 : BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact507 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.MetricFan)))
theorem fact509 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.MetricFan)))
theorem fact510 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact511 : ¬(PrespectralSpace TopologyByExample.MetricFan) :=
  propLogic1 _ _ fact510 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact512 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic8 _ _ fact511 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.MetricFan)))
theorem fact513 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact514 : T2Space TopologyByExample.MetricFan :=
  propLogic10 _ _ fact513 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact515 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact516 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic17 _ _ _ fact515 fact510 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact517 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic8 _ _ fact516 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.MetricFan)))
theorem fact518 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact519 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact518 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.MetricFan)))
theorem fact520 : T1Space TopologyByExample.MetricFan :=
  propLogic6 _ _ fact514 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact521 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact520 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.MetricFan)))
theorem fact522 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic6 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact523 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic6 _ _ fact513 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact524 : FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic41 _ _ _ _ fact518 fact523 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact525 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic8 _ _ fact510 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact526 : SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic44 _ _ _ fact519 fact524 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact527 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic6 _ _ fact521 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact528 : T0Space TopologyByExample.MetricFan :=
  propLogic10 _ _ fact506 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact529 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)) :=
  propLogic2 _ _ fact528 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.MetricFan)))
theorem fact530 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact531 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic0 _ _ _ fact530 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact532 : ¬(FirstCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic129 _ _ _ _ fact531 («conditional_rule.cofinite-point-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact533 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic1 _ _ fact532 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact534 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact535 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact536 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact535 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact537 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact536 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact538 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic21 _ _ fact537 («conditional_rule.cofinite-point-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact539 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic1 _ _ fact538 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact540 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact541 : BaireSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic25 _ _ fact540 («conditional_rule.cofinite-point-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact542 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact535 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact543 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic21 _ _ fact542 («conditional_rule.cofinite-point-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact544 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact545 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact546 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic14 _ _ fact545 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact547 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic20 _ _ fact546 («conditional_rule.cofinite-point-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact548 : CompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic5 _ («conditional_rule.cofinite-point-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact549 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact550 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact549 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact551 : TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic25 _ _ fact550 («conditional_rule.cofinite-point-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact552 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact553 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact552 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact554 : Countable (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic25 _ _ fact553 («conditional_rule.cofinite-point-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact555 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact556 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact555 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact557 : T1Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic25 _ _ fact556 («conditional_rule.cofinite-point-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact558 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic6 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact559 : ¬(SecondCountableTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic3 _ _ fact530 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact560 : ¬(Finite TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact559 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact561 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact560 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact562 : ¬(Finite (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic21 _ _ fact561 («conditional_rule.cofinite-point-finite» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact563 : ¬(DiscreteTopology TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact564 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic8 _ _ fact563 («conditional_rule.alexandroff-duplicate-discrete» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact565 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic42 _ _ fact564 («conditional_rule.cofinite-point-kc» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact566 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic3 _ _ fact547 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic59 _ _ _ _ fact554 fact551 fact543 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact568 : ¬(SecondCountableTopology (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic3 _ _ fact532 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact569 : ¬(TopologyByExample.SoberSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic45 _ _ _ fact549 fact535 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact570 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic14 _ _ fact569 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact571 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic21 _ _ fact570 («conditional_rule.cofinite-point-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact572 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic6 _ _ fact557 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact573 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic6 _ _ fact555 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact574 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact573 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact575 : T0Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic25 _ _ fact574 («conditional_rule.cofinite-point-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact576 : ¬(T2Space (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic42 _ _ fact564 («conditional_rule.cofinite-point-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact577 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic3 _ _ fact576 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact578 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic45 _ _ _ fact551 fact543 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact579 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) :=
  propLogic45 _ _ _ fact575 fact577 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))))
theorem fact580 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact581 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h1081 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1081
  have h1082 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1081
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h1082
  have h1083 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1081
    let h_nontrivial := h1082
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h1083
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1081
    let h_nontrivial := h1082
    let h_nonempty := h1083
    exact (inferInstance))
theorem fact582 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact580 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact583 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact581 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact584 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact583 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact585 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact582 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact586 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact587 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact582 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact588 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact589 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact588 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact590 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact591 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact590 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact592 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic17 _ _ _ fact589 fact591 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact593 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact580 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact594 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact593 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact595 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h1107 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1107
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1107
    exact (not_countable))
theorem fact596 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact597 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic95 _ _ fact581 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact598 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact580 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact599 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ fact580 fact597 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact600 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact599 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact601 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact602 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic44 _ _ _ fact585 fact596 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact603 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic15 _ _ _ fact583 fact595 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact604 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact596 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact605 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic71 _ _ _ fact583 fact604 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact606 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ _ fact604 fact580 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact607 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic110 _ _ _ _ _ fact586 fact583 fact598 fact595 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact608 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ fact605 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact609 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic3 _ _ fact592 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact610 : Finite Bool :=
  have h1136 : Finite Bool := inferInstance
  let : Finite Bool := h1136
  (by
    let X := Bool
    let h_finite := h1136
    exact (inferInstance))
theorem fact611 : AlexandrovDiscrete Bool :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact612 : TopologyByExample.BSpace Bool :=
  propLogic10 _ _ fact611 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact613 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact614 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic6 _ _ fact613 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact615 : BaireSpace Bool :=
  propLogic6 _ _ fact614 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact616 : TopologyByExample.CSpace Bool :=
  propLogic10 _ _ fact612 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact617 : CompactSpace Bool :=
  propLogic6 _ _ fact610 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact618 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic10 _ _ fact610 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact619 : PrespectralSpace Bool :=
  propLogic6 _ _ fact618 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact620 : LocallyCompactSpace Bool :=
  propLogic10 _ _ fact611 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact621 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic6 _ _ fact620 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact622 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic10 _ _ fact613 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact623 : T2Space Bool :=
  propLogic10 _ _ fact622 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact624 : T1Space Bool :=
  propLogic6 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact625 : TopologyByExample.DSpace Bool :=
  propLogic6 _ _ fact624 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Bool)))
theorem fact626 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact627 : SecondCountableTopology Bool :=
  propLogic10 _ _ fact626 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact628 : FirstCountableTopology Bool :=
  propLogic6 _ _ fact627 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact629 : TopologyByExample.KCSpace Bool :=
  propLogic6 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact630 : TopologyByExample.ScatteredSpace Bool :=
  propLogic10 _ _ fact613 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact631 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic10 _ _ fact610 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact632 : TopologyByExample.SoberSpace Bool :=
  propLogic6 _ _ fact623 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact633 : T0Space Bool :=
  propLogic10 _ _ fact630 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact634 : TopologyByExample.TDSpace Bool :=
  propLogic34 _ _ _ fact633 fact611 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact635 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic10 _ _ fact629 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact636 : ZeroDimensionalSpace Bool :=
  propLogic10 _ _ fact613 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact637 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact638 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact637 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact639 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact640 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact639 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact641 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact642 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact638 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact643 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact644 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact645 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact646 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact647 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact638 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact648 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact649 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact637 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact650 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic6 _ _ fact649 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact651 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact652 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact653 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact646 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact654 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact637 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact655 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact644 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact656 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact655 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact657 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic37 _ _ _ fact648 fact656 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact658 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic51 _ _ _ fact647 fact657 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact659 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact646 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact660 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact648 fact651 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact661 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic35 _ _ _ fact660 fact655 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact662 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact663 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact642 fact652 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact664 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic44 _ _ _ fact651 fact654 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact665 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact639 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact666 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic71 _ _ _ fact639 fact665 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact667 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic3 _ _ fact641 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact668 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic34 _ _ _ fact665 fact637 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact669 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic37 _ _ _ fact648 fact667 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact670 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic26 _ _ _ fact639 fact669 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact671 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic11 _ _ _ fact662 fact661 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact672 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ fact666 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact673 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_coreCompactSpace
theorem fact674 : ¬(LocallyCompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic3 _ _ fact673 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact675 : ¬(AlexandrovDiscrete TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact676 : ¬(TopologyByExample.CSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact677 : ¬(TopologyByExample.BSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact676 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact678 : BaireSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.baire
theorem fact679 : TopologyByExample.CoherentSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.coherent
theorem fact680 : ¬(CompactSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.not_compact
theorem fact681 : ¬(PrespectralSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact682 : Countable TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := inferInstance
theorem fact683 : TopologyByExample.SoberSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.sober
theorem fact684 : T0Space TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic10 _ _ fact683 (fun _ ↦ «conditional_rule.sober-implies-t0» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact685 : TopologyByExample.WellFilteredSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic10 _ _ fact683 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact686 : TopologyByExample.DSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop :=
  propLogic23 _ _ _ fact684 fact685 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact687 : ¬(Finite TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact688 : TopologyByExample.ScottTopologySpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop := TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop.scottTopologySpace
theorem fact689 : ¬(FirstCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic128 _ _ _ _ fact682 fact688 fact674 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact690 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic3 _ _ fact680 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact691 : ¬(SecondCountableTopology TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic3 _ _ fact689 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact692 : ¬(TopologyByExample.TDSpace TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop) :=
  propLogic15 _ _ _ fact688 fact675 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.OpenProblems.Solutions.TbeOp5131.ManyChainsTop)))
theorem fact693 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact694 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact693 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact695 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact696 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact694 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact697 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact698 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact697 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact699 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact697 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact700 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact697 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact701 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact693 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact702 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic6 _ _ fact701 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact703 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact704 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact705 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact706 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic10 _ _ fact693 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact707 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic22 _ _ _ fact697 fact705 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact708 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact709 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic44 _ _ _ fact703 fact706 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact710 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact711 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic11 _ _ _ fact710 fact704 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact712 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact711 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact713 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic34 _ _ _ fact710 fact693 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact714 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact715 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact714 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact716 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic3 _ _ fact715 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact717 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic45 _ _ _ fact710 fact716 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact718 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact719 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact718 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact720 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact719 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact721 : ¬(FirstCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic14 _ _ fact720 («conditional_rule.one-point-compactification-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact722 : ¬(AlexandrovDiscrete (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact721 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact723 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact724 : Countable (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact723 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.ArensFort)))
theorem fact725 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact720 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact726 : ¬(SecondCountableTopology (OnePoint TopologyByExample.ArensFort)) :=
  propLogic14 _ _ fact725 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.ArensFort)))
theorem fact727 : ¬(TopologyByExample.CSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic4 _ _ _ fact724 fact726 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact728 : ¬(TopologyByExample.BSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact727 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact729 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact730 : BaireSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact729 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact731 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic86 _ _ fact730 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact732 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact733 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact732 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact734 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact735 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact736 : T1Space TopologyByExample.ArensFort :=
  propLogic6 _ _ fact732 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact737 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact738 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact739 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic97 _ _ _ _ fact735 fact736 fact738 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact740 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact739 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact741 : ¬(LocallyCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic114 _ _ _ _ _ _ _ _ _ _ fact740 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact742 : ¬(PrespectralSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic1 _ _ fact741 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact743 : ¬(CompletelyRegularSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic115 _ _ _ _ fact736 fact739 («conditional_rule.one-point-compactification-completely-regular-iff» (X := (TopologyByExample.ArensFort)))
theorem fact744 : TopologyByExample.SoberSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact732 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ArensFort)))
theorem fact745 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ArensFort) :=
  propLogic17 _ _ _ fact744 fact740 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact746 : ¬(TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic116 _ _ _ _ fact745 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.ArensFort)))
theorem fact747 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact736 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact748 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact747 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact749 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic26 _ _ _ fact723 fact718 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact750 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact749 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact751 : ¬(Finite (OnePoint TopologyByExample.ArensFort)) :=
  propLogic8 _ _ fact750 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.ArensFort)))
theorem fact752 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact753 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ fact732 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact754 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ArensFort) :=
  propLogic15 _ _ _ fact753 fact750 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.ArensFort)))
theorem fact755 : ¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic14 _ _ fact754 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.ArensFort)))
theorem fact756 : ¬(SequentialSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic14 _ _ fact718 («conditional_rule.one-point-compactification-sequential-reflection» (X := (TopologyByExample.ArensFort)))
theorem fact757 : ¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic26 _ _ _ fact724 fact756 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact758 : TopologyByExample.SoberSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ fact732 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact759 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic6 _ _ fact747 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact760 : T0Space TopologyByExample.ArensFort :=
  propLogic10 _ _ fact729 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact761 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic2 _ _ fact760 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact762 : ¬(T2Space (OnePoint TopologyByExample.ArensFort)) :=
  propLogic119 _ _ _ fact739 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.ArensFort)))
theorem fact763 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact732 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact764 : ¬(ZeroDimensionalSpace (OnePoint TopologyByExample.ArensFort)) :=
  propLogic3 _ _ fact743 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact765 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic5 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact766 : BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact765 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact767 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact768 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact767 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact769 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact770 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact771 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact770 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact772 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact773 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact772 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact774 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic46 _ _ _ _ _ fact768 fact769 fact771 fact773 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact775 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic14 _ _ fact774 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact776 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic21 _ _ fact775 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact777 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact778 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact769 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact779 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact778 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact780 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact770 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact781 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact780 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact782 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact781 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact783 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic18 _ _ _ fact770 fact768 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact784 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact783 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition785 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := by
  have h1410 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.AlexandroffDuplicate.nonempty
  exact h1410
theorem fact786 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1411 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition785
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact787 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic8 _ _ fact773 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact788 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic21 _ _ fact787 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact789 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact790 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact789 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact791 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic44 _ _ _ fact790 fact783 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact792 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact791 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact793 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic45 _ _ _ fact769 fact773 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact794 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic14 _ _ fact793 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact795 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic21 _ _ fact794 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact796 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic6 _ _ fact780 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact797 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact796 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact798 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic6 _ _ fact770 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact799 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic2 _ _ fact798 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact800 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic25 _ _ fact799 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact801 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1440 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition785
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact802 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1443 : Nonempty (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point) := condition785
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact803 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic45 _ _ _ fact769 fact773 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact804 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic8 _ _ fact803 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact805 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic21 _ _ fact804 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CodedCylinderSpace.Point)))
theorem fact806 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact807 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact808 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic17 _ _ _ fact806 fact807 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact809 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact808 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact810 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact809 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact811 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact810 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact812 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact813 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact812 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact814 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact813 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact815 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact814 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact816 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact815 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact817 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact818 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact819 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact818 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact820 : ¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact819 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact821 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact812 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact822 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact821 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact823 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact822 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact824 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact825 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact824 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact826 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact827 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact826 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact828 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact825 fact827 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact829 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact643 fact828 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact830 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact829 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact831 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact832 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact833 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact832 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact834 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact833 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact835 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact826 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact836 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic10 _ _ fact835 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact837 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact836 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact838 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact834 fact837 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact839 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact650 fact838 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact840 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact839 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact841 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact842 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact843 : Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact841 fact842 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact844 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact651 fact843 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact845 : Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact844 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact846 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact847 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact848 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact847 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact849 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact848 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact850 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic66 _ _ _ fact653 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact851 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact850 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact852 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact832 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact853 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact854 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact853 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact855 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact852 fact854 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact856 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact654 fact855 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact857 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact856 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition858 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1535 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1535
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition859 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := by
  have h1536 : Nonempty TopologyByExample.KhalimskyLine := condition858
  let : Nonempty TopologyByExample.KhalimskyLine := h1536
  have h1534 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := inferInstance
  exact h1534
theorem fact860 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1537 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition859
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact861 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact833 fact836 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact862 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact649 fact861 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact863 : LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact862 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact864 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic66 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact865 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact864 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact866 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact867 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact868 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact866 fact867 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact869 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact663 fact868 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact870 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact869 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact871 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic44 _ _ _ fact841 fact852 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact872 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact871 fact853 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact873 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact664 fact872 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact874 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact873 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact875 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact876 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic11 _ _ _ fact875 fact846 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact877 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact876 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact878 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact877 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact879 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact878 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact880 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact879 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact881 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact807 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact882 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact881 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact883 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact882 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact884 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact875 fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact885 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic69 _ _ _ fact665 fact884 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact886 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact885 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact887 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1586 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition859
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact888 : ¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1589 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition859
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact889 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact876 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact890 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic68 _ _ _ fact889 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact891 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact890 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact892 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1598 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition859
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact893 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact894 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact893 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact895 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic31 _ _ _ fact894 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact896 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact895 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact897 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact898 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact899 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic19 _ _ _ fact898 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact900 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact899 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact901 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact902 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic6 _ _ fact901 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact903 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact904 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact903 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact905 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact904 fact854 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact906 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact902 fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact907 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact906 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact908 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact909 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact903 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact910 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact909 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact911 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact912 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic44 _ _ _ fact910 fact911 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact913 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact912 fact867 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact914 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact908 fact913 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact915 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact914 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact916 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact917 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic44 _ _ _ fact916 fact904 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact918 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact917 fact853 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact919 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact901 fact918 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact920 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact919 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact921 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact922 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic11 _ _ _ fact921 fact898 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact923 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact922 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact924 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic19 _ _ _ fact923 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact925 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact924 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact926 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact927 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact926 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact928 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic84 _ _ _ fact927 fact806 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact929 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact921 fact928 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact930 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic25 _ _ fact929 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact931 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic19 _ _ _ fact922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact932 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic21 _ _ fact931 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact933 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact934 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1666 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1665 : T2Space TopologyByExample.OpenLongRay := propLogic10 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact933 h1666
    exact h1665
theorem fact935 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact936 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ fact934 fact935 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact937 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic23 _ _ _ fact936 fact935 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact938 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact937 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact939 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact934 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact940 : T1Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact934 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact941 : T0Space TopologyByExample.OpenLongRay :=
  propLogic6 _ _ fact940 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact942 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact943 : BaireSpace ℝ :=
  propLogic6 _ _ fact942 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact944 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic10 _ _ fact328 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact945 : BaireSpace (ℝ × ℝ) :=
  have _h1681 : Nonempty ℝ := condition321
  have _h1682 : Nonempty ℝ := condition321
  propLogic89 _ _ _ _ _ fact943 fact355 fact944 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact946 : T2Space (ℝ × ℝ) :=
  propLogic90 _ _ fact316 fact316 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact947 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact946 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact948 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic6 _ _ fact947 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact949 : SecondCountableTopology ℝ :=
  propLogic10 _ _ fact354 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact950 : FirstCountableTopology ℝ :=
  propLogic6 _ _ fact949 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact951 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic90 _ _ fact950 fact950 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact952 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact355 fact355 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact953 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic90 _ _ fact949 fact949 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact954 : TopologyByExample.SoberSpace ℝ :=
  propLogic6 _ _ fact316 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact955 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact954 fact954 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact956 : T1Space (ℝ × ℝ) :=
  propLogic90 _ _ fact317 fact317 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact957 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic90 _ _ fact944 fact944 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (ℝ)) (Y := (ℝ)))
theorem fact958 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h1709 : Nonempty ℝ := condition321
  have _h1710 : Nonempty ℝ := condition321
  propLogic93 _ _ fact331 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact959 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1714 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1714
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact960 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic58 _ _ _ fact244 fact959 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact961 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact962 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact961 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact963 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact962 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact964 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic58 _ _ _ fact254 fact963 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact965 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact966 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic58 _ _ _ fact265 fact965 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact967 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact968 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact969 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic76 _ _ _ _ fact965 fact961 fact968 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition970 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h1731 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h1732 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1731
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h1732
  have h1730 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1731
    let h_nonempty := h1732
    exact (inferInstance))
  exact h1730
theorem fact971 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1729 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h1733 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition970
  propLogic68 _ _ _ fact969 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact972 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact968 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact973 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic15 _ _ _ fact961 fact972 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact974 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h1740 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h1741 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition970
  propLogic68 _ _ _ fact973 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact975 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact976 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic58 _ _ _ fact305 fact975 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition977 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1748 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1749 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1748
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1749
  have h1747 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1748
    let h_nonempty := h1749
    exact (inferInstance))
  exact h1747
theorem fact978 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1750 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1751 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact103 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact979 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1754 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1755 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact105 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact980 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1759 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1759
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact981 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h1760 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic73 _ _ _ _ _ _ _ fact980 fact107 fact109 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact982 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1764 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1765 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact104 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact983 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1768 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1769 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic64 _ _ _ _ _ fact111 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact984 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1773 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1773
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact985 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact984 fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact986 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact987 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact986 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact988 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact987 fact106 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact989 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact990 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact989 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact991 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic6 _ _ fact990 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact992 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact991 fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact993 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1787 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1788 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact114 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact994 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact995 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1791 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1792 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact994 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact996 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1795 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1796 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact116 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact997 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic10 _ _ fact989 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact998 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact997 fact118 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact999 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1803 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1804 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic74 _ _ _ fact119 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1000 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact990 fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1809 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1810 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact120 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1002 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1813 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1814 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic65 _ _ _ _ _ fact121 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1003 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1819 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1819
  have h1820 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1819
    let h_countable_bounded := h1820
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact1004 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1003 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1005 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1822 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic14 _ _ fact1004 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1006 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact1007 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic11 _ _ _ fact1006 fact994 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1008 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1009 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1830 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1831 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact1008 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1010 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic34 _ _ _ fact1006 fact989 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1011 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1010 fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1012 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1006 fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1013 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact994 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1014 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1842 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1843 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact1013 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1015 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1846 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1847 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact124 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1016 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1850 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1851 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic33 _ _ _ _ _ fact1007 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1017 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1854 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1855 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact101 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1018 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1019 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1018 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1020 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1861 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1861
theorem fact1021 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1860 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1862 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1019 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1022 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1023 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1022 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1024 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1867 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1868 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1023 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1025 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact1026 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1025 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1027 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact1026 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1028 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact1029 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic10 _ _ fact1028 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1030 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h1877 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1878 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic73 _ _ _ _ _ _ _ fact980 fact1027 fact1029 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1031 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1881 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1882 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1022 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1032 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact986 fact1025 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1033 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ fact1032 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact1034 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1025 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1035 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact984 fact1034 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1036 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact987 fact1026 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1037 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1027 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1038 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact991 fact1037 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1039 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1003 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1040 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1901 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1902 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1039 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1041 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1905 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1906 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact994 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1042 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact1043 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1042 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1044 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1911 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1912 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1043 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1045 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1915 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  propLogic14 _ _ fact1018 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1046 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact1007 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1047 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1920 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1921 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic72 _ _ _ fact1046 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1048 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact990 fact1027 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1049 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1926 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1927 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic33 _ _ _ _ _ fact1042 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1050 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1930 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic14 _ _ fact1004 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1051 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1933 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1934 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1008 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1052 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1053 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1937 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1938 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1052 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1054 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1055 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact1006 fact1054 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1056 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1943 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1944 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1013 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1057 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1013 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1058 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1949 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1950 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1057 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1059 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1953 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1954 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic33 _ _ _ _ _ fact1007 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1060 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact1061 : ¬(TopologyByExample.CountableDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic61 _ _ _ _ fact1006 fact1060 fact1039 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-hereditarily-connected-implies-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1062 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic3 _ _ fact1061 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact1063 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1962 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition977
  have _h1963 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1062 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1064 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1967 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1967
theorem fact1065 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1966 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h1968 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact425 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1066 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1971 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h1972 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact431 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1067 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic62 _ _ _ _ fact23 fact0 fact24 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact1068 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1978 : Nonempty (CofiniteTopology ℕ) := condition25
  propLogic1 _ _ fact1067 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact1069 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1980 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h1981 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic63 _ _ _ _ _ _ _ fact1068 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1070 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1984 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h1985 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact430 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1071 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact20 fact824 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1072 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ fact1071 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact1073 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact824 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1074 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact18 fact1073 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1075 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic6 _ _ fact824 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1076 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact21 fact1075 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1077 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact30 fact834 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1078 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact23 fact841 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1079 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2004 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h2005 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic32 _ _ _ fact846 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1080 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact14 fact852 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1081 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact29 fact833 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2012 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h2013 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic33 _ _ _ _ _ fact482 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1083 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact13 fact871 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1084 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2018 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h2019 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact8 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1085 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic6 _ _ fact0 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact1086 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic34 _ _ _ fact875 fact832 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1087 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact1085 fact1086 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1088 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact45 fact875 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1089 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2030 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h2031 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic33 _ _ _ _ _ fact7 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1090 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2034 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2035 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact103 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1091 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2038 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2039 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact105 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1092 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact1093 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2042 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2043 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic73 _ _ _ _ _ _ _ fact1092 fact107 fact109 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1094 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2046 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2047 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact104 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1095 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact1096 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1095 fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1097 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact359 fact106 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1098 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2055 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2056 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact114 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1099 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2059 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2060 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact116 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1100 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2063 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2064 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic74 _ _ _ fact119 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1101 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact360 fact107 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1102 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2069 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2070 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact120 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1103 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2073 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2074 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic65 _ _ _ _ _ fact121 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1104 : T1Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact372 fact100 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1105 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2079 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact124 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1106 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2083 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h2084 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact101 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1107 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1108 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1107 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1109 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1107 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1110 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1109 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1111 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1112 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact1110 fact1111 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1113 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1112 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1114 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2098 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2098
theorem fact1115 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2097 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2099 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic73 _ _ _ _ _ _ _ fact640 fact1108 fact1113 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1116 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact642 fact1110 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1117 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact1118 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2104 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2105 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic64 _ _ _ _ _ fact1117 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1119 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2108 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2109 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact646 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1120 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1109 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1121 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact647 fact1120 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1122 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic6 _ _ fact1108 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1123 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact650 fact1122 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1124 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1125 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact651 fact1124 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1126 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact652 fact1111 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1127 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2124 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2125 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact653 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1128 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic10 _ _ fact1107 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1129 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact654 fact1128 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1130 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2132 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2133 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic72 _ _ _ fact658 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1131 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact649 fact1108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2138 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2139 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact659 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1133 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact1110 fact1111 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1134 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic85 _ _ _ _ _ fact663 fact1133 fact650 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1135 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic44 _ _ _ fact1124 fact1128 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1136 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact664 fact1135 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1137 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact666 fact1112 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1138 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1139 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact665 fact1138 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1140 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2154 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2155 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact670 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1141 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2158 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2159 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact671 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1142 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic23 _ _ _ fact672 fact1113 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1143 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2164 : Nonempty TopologyByExample.KhalimskyLine := condition858
  have _h2165 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1114
  propLogic30 _ _ _ fact657 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1144 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2168 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2168
theorem fact1145 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h2169 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic78 _ _ _ _ _ _ _ fact695 fact107 fact109 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1146 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2173 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic120 _ _ _ _ _ fact111 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1147 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2177 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2178 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic66 _ _ _ fact704 («conditional_rule.product-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1148 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic58 _ _ _ fact706 fact118 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1149 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2183 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2184 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic80 _ _ _ fact119 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1150 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic58 _ _ _ fact709 fact117 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1151 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2189 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2190 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic66 _ _ _ fact712 («conditional_rule.product-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1152 : TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic58 _ _ _ fact713 fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1153 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic58 _ _ _ fact710 fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1154 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2197 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic66 _ _ _ fact714 («conditional_rule.product-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1155 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2201 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2202 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic68 _ _ _ fact124 («conditional_rule.product-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1156 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2205 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1144
  have _h2206 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic99 _ _ _ _ _ fact711 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1157 : Nonempty (OnePoint ℚ) := by
  have h2209 : Nonempty (OnePoint ℚ) := inferInstance
  exact h2209
theorem fact1158 : ¬(AlexandrovDiscrete ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2210 : Nonempty (OnePoint ℚ) := condition1157
  have _h2211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact103 («conditional_rule.product-alexandrov» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1159 : ¬(TopologyByExample.BSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2214 : Nonempty (OnePoint ℚ) := condition1157
  have _h2215 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact105 («conditional_rule.product-b-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1160 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact1161 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic6 _ _ fact1160 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact1162 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1163 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1164 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic1 _ _ fact1163 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1165 : ¬(BaireSpace ℚ) :=
  propLogic39 _ _ _ _ fact126 fact1161 fact1164 (fun _ _ _ ↦ «conditional_rule.countable-baire-open-orbits-implies-alexandrov» (X := (ℚ)))
theorem fact1166 : ¬(BaireSpace (OnePoint ℚ)) :=
  propLogic113 _ _ _ _ _ _ _ _ _ _ fact1165 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1167 : ¬(BaireSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2228 : Nonempty (OnePoint ℚ) := condition1157
  have _h2229 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic63 _ _ _ _ _ _ _ fact1166 («conditional_rule.product-baire-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1168 : ¬(TopologyByExample.CSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2232 : Nonempty (OnePoint ℚ) := condition1157
  have _h2233 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact104 («conditional_rule.product-c-space» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1169 : ¬(TopologyByExample.CoherentSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2236 : Nonempty (OnePoint ℚ) := condition1157
  have _h2237 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic64 _ _ _ _ _ fact111 («conditional_rule.product-coherent-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1170 : CompactSpace (OnePoint ℚ) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (ℚ)))
theorem fact1171 : CompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1170 fact112 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1172 : ¬(LocallyCompactSpace (OnePoint ℚ)) :=
  propLogic114 _ _ _ _ _ _ _ _ _ _ fact1163 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1173 : ¬(PrespectralSpace (OnePoint ℚ)) :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (OnePoint ℚ)))
theorem fact1174 : ¬(PrespectralSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2248 : Nonempty (OnePoint ℚ) := condition1157
  have _h2249 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact1173 («conditional_rule.product-compact-open-basis» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1175 : TopologyByExample.SoberSpace ℚ :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1176 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic17 _ _ _ fact1175 fact1163 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1177 : ¬(TopologyByExample.CoreCompactSpace (OnePoint ℚ)) :=
  propLogic116 _ _ _ _ fact1176 («conditional_rule.one-point-compactification-core-compact» (X := (ℚ)))
theorem fact1178 : ¬(TopologyByExample.CoreCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2258 : Nonempty (OnePoint ℚ) := condition1157
  have _h2259 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic30 _ _ _ fact1177 («conditional_rule.product-core-compact» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1179 : ¬(Countable ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2262 : Nonempty (OnePoint ℚ) := condition1157
  have _h2263 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact114 («conditional_rule.product-countable» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1180 : T1Space ℚ :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1181 : T1Space (OnePoint ℚ) :=
  propLogic2 _ _ fact1180 («conditional_rule.one-point-compactification-t1» (X := (ℚ)))
theorem fact1182 : TopologyByExample.DSpace (OnePoint ℚ) :=
  propLogic6 _ _ fact1181 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint ℚ)))
theorem fact1183 : TopologyByExample.DSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1182 fact115 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1184 : ¬(Finite ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2274 : Nonempty (OnePoint ℚ) := condition1157
  have _h2275 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact116 («conditional_rule.product-finite» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1185 : ¬(FirstCountableTopology (OnePoint ℚ)) := TopologyByExample.OpcRationals.not_firstCountableTopology
theorem fact1186 : ¬(FirstCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2278 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic14 _ _ fact1185 («conditional_rule.product-first-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1187 : ¬(TopologyByExample.KCSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2281 : Nonempty (OnePoint ℚ) := condition1157
  have _h2282 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic74 _ _ _ fact119 («conditional_rule.product-kc-space-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1188 : ¬(LocallyCompactSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2285 : Nonempty (OnePoint ℚ) := condition1157
  have _h2286 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic72 _ _ _ fact1172 («conditional_rule.product-locally-compact-factors» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1189 : ¬(TopologicalSpace.NoetherianSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2289 : Nonempty (OnePoint ℚ) := condition1157
  have _h2290 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact120 («conditional_rule.product-noetherian» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1190 : ¬(TopologyByExample.ScottTopologySpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2293 : Nonempty (OnePoint ℚ) := condition1157
  have _h2294 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic65 _ _ _ _ _ fact121 («conditional_rule.product-scott-transfers» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1191 : ¬(SecondCountableTopology (OnePoint ℚ)) :=
  propLogic3 _ _ fact1185 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (OnePoint ℚ)))
theorem fact1192 : ¬(SecondCountableTopology ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2299 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic14 _ _ fact1191 («conditional_rule.product-second-countable-first-factor» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1193 : TopologyByExample.SoberSpace (OnePoint ℚ) :=
  propLogic118 _ _ _ _ _ _ _ _ _ _ fact147 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1194 : TopologyByExample.SoberSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1193 fact108 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1195 : TopologyByExample.TDSpace (OnePoint ℚ) :=
  propLogic6 _ _ fact1181 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint ℚ)))
theorem fact1196 : TopologyByExample.TDSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1195 fact122 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1197 : T0Space ℚ :=
  propLogic6 _ _ fact1180 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1198 : T0Space (OnePoint ℚ) :=
  propLogic2 _ _ fact1197 («conditional_rule.one-point-compactification-t0» (X := (ℚ)))
theorem fact1199 : T0Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1198 fact123 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1200 : T1Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1181 fact100 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1201 : ¬(T2Space ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2318 : Nonempty (OnePoint ℚ) := condition1157
  have _h2319 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact124 («conditional_rule.product-t2» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1202 : TopologyByExample.WellFilteredSpace (OnePoint ℚ) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact147 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℚ)))
theorem fact1203 : TopologyByExample.WellFilteredSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic23 _ _ _ fact1202 fact109 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1204 : ¬(ZeroDimensionalSpace ((OnePoint ℚ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h2326 : Nonempty (OnePoint ℚ) := condition1157
  have _h2327 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition344
  propLogic32 _ _ _ fact101 («conditional_rule.product-zero-dimensional» (X := (OnePoint ℚ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1205 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1206 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1207 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact1208 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic88 _ _ _ _ fact1205 fact1206 fact1207 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1209 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2332 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2332
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1210 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2334 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2334
theorem fact1211 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2333 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2335 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic32 _ _ _ fact1208 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1212 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact1213 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact1212 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1214 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2340 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2341 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic32 _ _ _ fact1213 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1215 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact926 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1216 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1217 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1216 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1218 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1219 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic44 _ _ _ fact1216 fact1218 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1220 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic10 _ _ fact1219 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1221 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2352 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2353 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic73 _ _ _ _ _ _ _ fact1215 fact1217 fact1220 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1222 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact910 fact1216 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1223 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2358 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2359 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic67 _ _ _ _ _ fact893 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1224 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1225 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1226 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact1224 fact1225 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1227 : ¬(PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2364 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2365 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic32 _ _ _ fact1212 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1228 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact903 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1229 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic6 _ _ fact1228 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1230 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1217 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1231 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact1229 fact1230 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1232 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic6 _ _ fact1206 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1233 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact904 fact1232 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1234 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact1228 fact1217 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1235 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact893 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2384 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2385 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic30 _ _ _ fact1235 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1237 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic44 _ _ _ fact1216 fact1218 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1238 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic85 _ _ _ _ _ fact912 fact1237 fact1229 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1239 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact917 fact1206 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1240 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact1241 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2394 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h2395 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1210
  propLogic32 _ _ _ fact1240 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1242 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic23 _ _ _ fact927 fact1205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1243 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact1244 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1243 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact1245 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1244 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact1246 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1247 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1248 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact1245 fact1247 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1249 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1248 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1250 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact450 fact1249 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1251 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2414 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2414
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2414
    exact (not_countable))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1252 : Nonempty (WithDiscreteTopology ℝ) := by
  have h2417 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2417
  have h2418 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2417
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2418
  have h2416 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2417
    let h_infinite := h2418
    exact (inferInstance))
  exact h2416
theorem fact1253 : ¬(Countable ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) :=
  have _h2415 : Nonempty TopologyByExample.Telophase := condition476
  have _h2419 : Nonempty (WithDiscreteTopology ℝ) := condition1252
  propLogic32 _ _ _ fact1251 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1254 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1255 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1254 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact1256 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1255 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact1257 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1256 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1258 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact461 fact1257 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1259 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1254 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1260 : FirstCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact470 fact1259 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1261 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1262 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact1261 fact1251 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1263 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) :=
  have _h2440 : Nonempty TopologyByExample.Telophase := condition476
  propLogic14 _ _ fact1262 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1264 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1261 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1265 : T0Space ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact495 fact1264 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1266 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact446 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1267 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic1 _ _ fact1266 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact1268 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2451 : Nonempty TopologyByExample.Telophase := condition476
  have _h2452 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact1267 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1269 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2455 : Nonempty TopologyByExample.Telophase := condition476
  have _h2456 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact1266 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1270 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2459 : Nonempty TopologyByExample.Telophase := condition476
  have _h2460 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic82 _ _ _ _ _ _ _ fact817 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1271 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic6 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1272 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic22 _ _ _ fact1271 fact1267 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1273 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2467 : Nonempty TopologyByExample.Telophase := condition476
  have _h2468 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact1272 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1274 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2471 : Nonempty TopologyByExample.Telophase := condition476
  have _h2472 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic79 _ _ _ _ _ fact439 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1275 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact442 fact1073 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1276 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2477 : Nonempty TopologyByExample.Telophase := condition476
  have _h2478 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact446 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1277 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact450 fact834 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1278 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2483 : Nonempty TopologyByExample.Telophase := condition476
  have _h2484 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact457 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1279 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2487 : Nonempty TopologyByExample.Telophase := condition476
  have _h2488 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact846 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1280 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1281 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2491 : Nonempty TopologyByExample.Telophase := condition476
  have _h2492 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact1280 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1282 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact470 fact852 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1283 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic22 _ _ _ fact824 fact1280 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1284 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2499 : Nonempty TopologyByExample.Telophase := condition476
  have _h2500 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic80 _ _ _ fact1283 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1285 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact449 fact833 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1286 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2505 : Nonempty TopologyByExample.Telophase := condition476
  have _h2506 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic66 _ _ _ fact479 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1287 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic22 _ _ _ fact1271 fact1267 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1288 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2511 : Nonempty TopologyByExample.Telophase := condition476
  have _h2512 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic99 _ _ _ _ _ fact1287 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1289 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact469 fact871 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1290 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2517 : Nonempty TopologyByExample.Telophase := condition476
  have _h2518 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact877 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1291 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact1271 fact1086 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1292 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic58 _ _ _ fact495 fact875 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1293 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1294 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2525 : Nonempty TopologyByExample.Telophase := condition476
  have _h2526 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact1293 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1295 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1293 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1296 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2531 : Nonempty TopologyByExample.Telophase := condition476
  have _h2532 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact1295 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1297 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2535 : Nonempty TopologyByExample.Telophase := condition476
  have _h2536 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic83 _ _ _ _ _ fact876 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1298 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic3 _ _ fact1295 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1299 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic45 _ _ _ fact875 fact1298 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1300 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2543 : Nonempty TopologyByExample.Telophase := condition476
  have _h2544 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic68 _ _ _ fact1299 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1301 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
theorem fact1302 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
theorem fact1303 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
theorem fact1304 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ fact1301 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1305 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1304 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1306 : Finite TopologyByExample.Pseudocircle := inferInstance
theorem fact1307 : Countable TopologyByExample.Pseudocircle :=
  propLogic6 _ _ fact1306 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
theorem fact1308 : T0Space TopologyByExample.Pseudocircle := inferInstance
theorem fact1309 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic71 _ _ _ fact1306 fact1308 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
theorem fact1310 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic10 _ _ fact1309 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1311 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic23 _ _ _ fact1308 fact1310 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
theorem fact1312 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic71 _ _ _ fact1306 fact1308 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1313 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic3 _ _ fact1302 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1314 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic34 _ _ _ fact1308 fact1301 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
theorem fact1315 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic37 _ _ _ fact1303 fact1313 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
theorem fact1316 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic26 _ _ _ fact1312 fact1315 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1317 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1318 : FrechetUrysohnSpace ℚ :=
  propLogic10 _ _ fact128 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact1319 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1320 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic15 _ _ _ fact1318 fact1319 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact1321 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic16 _ _ _ fact1180 fact1320 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
theorem fact1322 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic1 _ _ fact1163 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1323 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic1 _ _ fact1322 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1324 : TopologyByExample.KCSpace ℚ :=
  propLogic6 _ _ fact147 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact1325 : TopologyByExample.CoherentSpace ℚ :=
  propLogic6 _ _ fact1324 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1326 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact1162 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1327 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact1163 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1328 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact1329 : CompletelyRegularSpace ℚ :=
  propLogic10 _ _ fact1317 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact1330 : TopologyByExample.DSpace ℚ :=
  propLogic6 _ _ fact1180 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1331 : ¬(Finite ℚ) :=
  propLogic3 _ _ fact1328 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic3 _ _ fact1326 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1333 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic43 _ _ _ _ fact126 fact128 fact1163 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (ℚ)))
theorem fact1334 : TopologyByExample.TDSpace ℚ :=
  propLogic6 _ _ fact1180 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1335 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic10 _ _ fact1324 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1336 : ZeroDimensionalSpace ℚ :=
  propLogic27 _ _ _ fact126 fact1329 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1337 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact1338 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h2606 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h2606
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact1339 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1338 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1340 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic16 _ _ _ fact975 fact1338 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1341 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2612 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2612
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1342 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic6 _ _ fact1341 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1343 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact1344 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic10 _ _ fact1343 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1345 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ fact967 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1346 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic101 _ _ _ _ fact965 fact962 fact967 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1347 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1346 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1348 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic15 _ _ _ fact1344 fact1339 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1349 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic26 _ _ _ fact965 fact1348 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1350 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact1351 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ fact1025 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1352 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact1353 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic61 _ _ _ _ fact1054 fact1025 fact1352 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1354 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic23 _ _ _ fact1054 fact1029 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1355 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact1356 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic22 _ _ _ fact1025 fact1355 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1357 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact1358 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact1018 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1359 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact1052 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1360 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact1359 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1361 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic3 _ _ fact1353 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1362 : BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact12 fact508 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1363 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact17 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1364 : CompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact19 fact509 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1365 : ¬(PrespectralSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic32 _ _ _ fact512 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1366 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic32 _ _ _ fact517 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1367 : Countable ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact32 fact519 («conditional_rule.sum-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1368 : TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact6 fact522 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1369 : FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact37 fact524 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1370 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact39 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1371 : ¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic32 _ _ _ fact525 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1372 : SecondCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact44 fact526 («conditional_rule.sum-second-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1373 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact9 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1374 : TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact42 fact527 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1375 : T0Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact46 fact529 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1376 : T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))) :=
  propLogic84 _ _ _ fact1 fact521 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1377 : ¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact47 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1378 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact48 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1379 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan)))) :=
  propLogic30 _ _ _ fact49 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.CofinitePoint (TopologyByExample.MetricFan))))
theorem fact1380 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1381 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1382 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1383 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1382 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1384 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1381 fact1383 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1385 : BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic69 _ _ _ fact1380 fact1384 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1386 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact254 fact834 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1387 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic69 _ _ _ fact1123 fact1386 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1388 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact258 fact1387 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1389 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic25 _ _ fact1388 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1390 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ fact963 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1391 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1392 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic10 _ _ fact1391 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1393 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1392 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1394 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1390 fact1393 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1395 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic69 _ _ _ fact1389 fact1394 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1396 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact265 fact841 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1397 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic69 _ _ _ fact1125 fact1396 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1398 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact266 fact1397 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1399 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic25 _ _ fact1398 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1400 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ fact965 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1401 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1402 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic58 _ _ _ fact1401 fact1382 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1403 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1400 fact1402 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1404 : Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic69 _ _ _ fact1399 fact1403 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1405 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h2728 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h2729 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic32 _ _ _ fact846 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1406 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1405 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1407 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1406 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1408 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic21 _ _ fact1407 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1409 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic66 _ _ _ fact1408 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1410 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ _ fact300 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1411 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic21 _ _ fact1410 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1412 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic66 _ _ _ fact1411 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1413 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact305 fact875 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1414 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic69 _ _ _ fact1139 fact1413 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1415 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact306 fact1414 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1416 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic25 _ _ fact1415 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1417 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ fact975 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1418 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1419 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1418 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1420 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1417 fact1419 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1421 : T0Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic69 _ _ _ fact1416 fact1420 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1422 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h2760 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  let : Nonempty TopologyByExample.NatTopScottSpace := h2760
  have h2759 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h2759
theorem fact1423 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h2761 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition1422
  propLogic28 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1424 : ¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic66 _ _ _ fact1423 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1425 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1426 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ fact1425 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1427 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1426 fact695 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1428 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2773 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2773
  have h2774 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2773
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2774
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2773
    let h_infinite := h2774
    exact (Infinite.not_finite))
theorem fact1429 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ _ fact1246 fact1428 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1430 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact1429 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1431 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1249 fact702 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1432 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact1251 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1433 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact704 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1434 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact1428 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1435 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact707 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1436 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1248 fact701 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1437 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact1429 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1438 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact1437 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1439 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1440 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1246 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact1441 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact1439 fact1440 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact1442 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1441 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1443 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic10 _ _ fact1442 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1444 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic44 _ _ _ fact1443 fact1257 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1445 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1444 fact708 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1446 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact1262 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1447 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact712 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1448 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1264 fact710 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1449 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact714 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1450 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact715 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1451 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact711 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1452 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact717 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1453 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1454 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1455 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact1456 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic88 _ _ _ _ fact1453 fact1454 fact1455 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1457 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1456 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1458 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1459 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact638 fact1458 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1460 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1458 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1461 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact642 fact1460 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1462 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1463 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact643 fact1462 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1464 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact646 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1465 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1458 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1466 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact647 fact1465 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1467 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic10 _ _ fact1460 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1468 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact1467 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1469 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact650 fact1468 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1470 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1455 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1471 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact653 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1472 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ fact1454 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1473 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact654 fact1472 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1474 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact658 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1475 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact649 fact1467 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1476 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact659 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1477 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact664 fact1454 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1478 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact1479 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1478 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1480 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic84 _ _ _ fact665 fact1453 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1481 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact670 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1482 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact671 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1483 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic30 _ _ _ fact657 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1484 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact1485 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact1486 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1487 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic16 _ _ _ fact1484 fact1486 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1488 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1487 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1489 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1490 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1491 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1490 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1492 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1491 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1493 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1490 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1494 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic6 _ _ fact238 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1495 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact1496 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic71 _ _ _ fact1495 fact1484 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1497 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact1496 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1498 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic84 _ _ _ fact1494 fact1497 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1499 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1485 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1500 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1499 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1501 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1489 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1502 : ¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1501 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1503 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ fact1496 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1504 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic17 _ _ _ fact1503 fact1489 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1505 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1504 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1506 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact1507 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic84 _ _ _ fact266 fact1506 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1508 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1509 : TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic84 _ _ _ fact462 fact1508 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1510 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1499 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1511 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1510 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1512 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic71 _ _ _ fact1495 fact1484 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1513 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic22 _ _ _ fact1512 fact1486 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1514 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact1513 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1515 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1514 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1516 : ¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1489 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1517 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1499 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1518 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1517 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1519 : ¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic111 _ _ _ fact1512 fact1486 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1520 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ _ _ fact1506 fact1519 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1521 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1520 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1522 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ fact1514 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1523 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1522 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1524 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact1525 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact1524 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1526 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic30 _ _ _ fact300 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1527 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic6 _ _ fact1484 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1528 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic84 _ _ _ fact306 fact1527 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1529 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic44 _ _ _ fact256 fact462 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1530 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact1529 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1531 : TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic84 _ _ _ fact1530 fact1503 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1532 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic17 _ _ _ fact306 fact300 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1533 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1532 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1534 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact832 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1535 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact255 fact1534 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1536 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1537 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic10 _ _ fact1534 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1538 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact256 fact1537 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1539 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact1494 fact825 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1540 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact245 fact1073 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1541 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic10 _ _ fact255 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1542 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact1541 fact1075 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1543 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact258 fact834 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1544 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact266 fact841 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1545 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1546 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact472 fact852 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1547 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1548 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic22 _ _ _ fact238 fact1547 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1549 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1548 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1550 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact257 fact833 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1551 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic44 _ _ _ fact256 fact462 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1552 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact1551 fact866 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1553 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact471 fact871 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1554 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact877 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1555 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact300 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1556 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic84 _ _ _ fact306 fact875 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1557 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact300 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1558 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1557 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1559 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact1557 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1560 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1559 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1561 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact876 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1562 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic3 _ _ fact1559 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1563 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic45 _ _ _ fact306 fact1562 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1564 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact1563 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1565 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1566 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic68 _ _ _ fact1565 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1567 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact1537 fact1116 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1568 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact256 fact1567 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1569 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1118 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1570 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic68 _ _ _ fact1569 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1571 : ¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1119 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1572 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic68 _ _ _ fact1571 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1573 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact834 fact1123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1574 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact258 fact1573 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1575 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact841 fact1125 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1576 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact266 fact1575 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1577 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact852 fact1129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1578 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact472 fact1577 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1579 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact833 fact1131 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1580 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact257 fact1579 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1581 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact866 fact1134 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1582 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact1551 fact1581 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1583 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact871 fact1136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1584 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact471 fact1583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1585 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact875 fact1139 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1586 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic69 _ _ _ fact306 fact1585 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1587 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ _ fact1532 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1588 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3070 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h3071 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact228 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1589 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1588 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1590 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1589 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1591 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3078 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h3079 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact227 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1592 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1591 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1593 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1592 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1594 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic66 _ _ _ fact1118 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1595 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1594 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1596 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic66 _ _ _ fact1119 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1597 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1596 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1598 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ _ fact1547 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1599 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3096 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic14 _ _ fact220 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1600 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1599 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1601 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1600 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1602 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic23 _ _ _ fact253 fact833 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1603 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic69 _ _ _ fact1131 fact1602 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1604 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact257 fact1603 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1605 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic66 _ _ _ fact1132 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1606 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1605 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1607 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact1608 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3113 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h3114 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic33 _ _ _ _ _ fact1607 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1609 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1608 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1610 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1609 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1611 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3121 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic14 _ _ fact292 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1612 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1611 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1613 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1612 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1614 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact1615 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact1614 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1616 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3130 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h3131 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic30 _ _ _ fact1615 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1617 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1616 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1618 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1617 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1619 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h3138 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  have _h3139 : Nonempty TopologyByExample.NatUpperSpace := condition1064
  propLogic33 _ _ _ _ _ fact1614 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1620 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic68 _ _ _ fact1619 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1621 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic31 _ _ _ fact1620 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1622 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact695 fact1115 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1623 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1118 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1624 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1119 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1625 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact700 fact1121 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1626 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact702 fact1123 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1627 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact703 fact1125 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1628 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1629 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact705 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1630 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact706 fact1129 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1631 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1632 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact701 fact1131 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic31 _ _ _ fact1132 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1634 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact708 fact1134 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1635 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact709 fact1136 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1636 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1637 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic24 _ _ _ fact710 fact1139 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1638 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact714 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1639 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1640 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact711 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1641 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic19 _ _ _ fact717 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1642 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact695 fact1221 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1643 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic68 _ _ _ fact1223 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1644 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact699 fact1226 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1645 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic66 _ _ _ fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1646 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact706 fact1233 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1647 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact708 fact1238 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1648 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact709 fact1239 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1649 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic66 _ _ _ fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1650 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic69 _ _ _ fact710 fact1242 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1651 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic66 _ _ _ fact711 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1652 : BaireSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instBaireSpace
theorem fact1653 : BaireSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic24 _ _ _ fact1652 fact1221 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1654 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact695 fact1653 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1655 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1656 : CompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1655 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1657 : CompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic24 _ _ _ fact1656 fact1226 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1658 : CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact699 fact1657 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1659 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1655 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1660 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic10 _ _ fact1659 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1661 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic6 _ _ fact1660 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1662 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic24 _ _ _ fact1661 fact1231 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1663 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact702 fact1662 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1664 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic66 _ _ _ fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1665 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1666 : ¬(FirstCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1665 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1667 : ¬(FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic68 _ _ _ fact1666 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1668 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1669 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic24 _ _ _ fact1668 fact1238 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1670 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact708 fact1669 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1671 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1672 : ¬(SecondCountableTopology ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic19 _ _ _ fact1671 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1673 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic68 _ _ _ fact1672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1674 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1675 : T0Space ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic24 _ _ _ fact1674 fact1242 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1676 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic69 _ _ _ fact710 fact1675 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.TwoOmegaOneTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1677 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact1678 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact1677 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1679 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h3248 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h3248
theorem fact1680 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3247 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h3249 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1679
  propLogic68 _ _ _ fact1678 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1681 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic68 _ _ _ fact1680 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1682 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1683 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact909 fact1682 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1684 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact1534 fact1683 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1685 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact817 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1686 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact1682 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1687 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact910 fact1686 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1688 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact1537 fact1687 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1689 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3266 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h3267 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1679
  propLogic79 _ _ _ _ _ fact893 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1690 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic68 _ _ _ fact1689 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1691 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic10 _ _ fact909 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1692 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact1682 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1693 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact1691 fact1692 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1694 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact1075 fact1693 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1695 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic10 _ _ fact1686 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1696 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic6 _ _ fact1695 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1697 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact1229 fact1696 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1698 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact834 fact1697 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1699 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact846 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1700 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3290 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  propLogic14 _ _ fact1677 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1701 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic68 _ _ _ fact1700 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1702 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact1283 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1703 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact1228 fact1695 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1704 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact833 fact1703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1705 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1706 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic44 _ _ _ fact1686 fact1705 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1707 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic81 _ _ _ _ _ fact912 fact1706 fact1696 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1708 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact866 fact1707 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1709 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact877 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1710 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact1711 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h3309 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h3310 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1679
  propLogic68 _ _ _ fact1710 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1712 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic68 _ _ _ fact1711 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1713 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact1714 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic58 _ _ _ fact927 fact1713 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1715 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic69 _ _ _ fact875 fact1714 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1716 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact1293 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1717 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact1295 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1718 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact876 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1719 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic66 _ _ _ fact1299 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1720 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact1229 fact254 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1721 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact357 fact1720 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1722 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1723 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact911 fact1722 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1724 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact371 fact1723 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1725 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic34 _ _ _ fact927 fact903 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1726 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic6 _ _ fact304 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1727 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact1725 fact1726 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1728 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact405 fact1727 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1729 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact927 fact305 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1730 : T0Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact411 fact1729 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1731 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1732 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1733 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact1732 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1734 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic7 _ _ _ _ fact916 fact1731 fact1733 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1735 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3353 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h3354 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic66 _ _ _ fact1734 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1736 : ¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1735 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1737 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1738 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1737 fact695 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1739 : BaireSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact1215 fact1738 («conditional_rule.sum-baire» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1740 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact812 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1741 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic68 _ _ _ fact1740 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1742 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic66 _ _ _ fact893 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1743 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic6 _ _ fact826 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1744 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact1743 fact699 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1745 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact1224 fact1744 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1746 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact837 fact702 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1747 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact1229 fact1746 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1748 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact842 fact703 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1749 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact916 fact1748 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1750 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact854 fact706 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1751 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact904 fact1750 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1752 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact836 fact701 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1753 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact1228 fact1752 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1754 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact867 fact708 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1755 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact912 fact1754 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1756 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact853 fact709 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1757 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact917 fact1756 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1758 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact806 fact710 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1759 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic69 _ _ _ fact927 fact1758 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1760 : TopologyByExample.CoreCompactSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact1250 fact451 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1761 : ¬(Countable (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact1253 («conditional_rule.sum-countable» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1762 : TopologyByExample.DSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact1258 fact463 («conditional_rule.sum-d-space» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1763 : FirstCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact1260 fact473 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1764 : ¬(SecondCountableTopology (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic66 _ _ _ fact1263 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1765 : ¬(TopologyByExample.TDSpace (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact492 («conditional_rule.sum-t-d» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1766 : T0Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic69 _ _ _ fact1265 fact496 («conditional_rule.sum-t0» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact1767 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h3417 : Nonempty (CofiniteTopology ℕ) := condition25
  have _h3418 : Nonempty TopologyByExample.NatTopScottSpace := condition223
  propLogic32 _ _ _ fact1557 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1768 : ¬(T1Space (((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ)) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic68 _ _ _ fact1767 («conditional_rule.sum-t1» (X := ((TopologyByExample.Telophase) × (WithDiscreteTopology ℝ))) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1769 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h3424 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3424
  have h3425 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3424
    exact (inferInstance))
  let : Nonempty Bool := h3425
  have h3423 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h3424
    let h_nonempty := h3425
    exact (inferInstance))
  exact h3423
theorem fact1770 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3426 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3427 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic68 _ _ _ fact221 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1771 : ¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1770 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1772 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3432 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3433 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic68 _ _ _ fact228 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1773 : ¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1772 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1774 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3438 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3439 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic68 _ _ _ fact227 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1775 : ¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1774 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1776 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact1777 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3444 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3445 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic79 _ _ _ _ _ fact1776 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1778 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1777 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1779 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h3453 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h3453
  have h3454 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h3453
    exact (inferInstance))
  let : Nonempty Bool := h3454
  (by
    let I := Bool
    let h_nontrivial := h3453
    let h_nonempty := h3454
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact1780 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact1779 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1781 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact1780 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1782 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3457 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3458 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic66 _ _ _ fact1781 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1783 : ¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1782 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1784 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact1785 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3463 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3464 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic66 _ _ _ fact1784 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1786 : ¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1785 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1787 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact1788 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1787 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1789 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact1788 fact254 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1790 : TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact1037 fact1789 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1791 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact1792 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1791 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1793 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact1779 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1794 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic26 _ _ _ fact1792 fact1793 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1795 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3483 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3484 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic66 _ _ _ fact1794 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1796 : ¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1795 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1797 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact1798 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1797 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1799 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact1798 fact1722 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1800 : TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact1354 fact1799 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1801 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact1802 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3496 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3497 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic68 _ _ _ fact1801 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1803 : ¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1802 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1804 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3502 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  propLogic14 _ _ fact220 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1805 : ¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1804 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1806 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic3 _ _ fact1776 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1807 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3509 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3510 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic66 _ _ _ fact1806 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1808 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1807 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1809 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3515 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3516 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic83 _ _ _ _ _ fact1607 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1810 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1809 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1811 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3521 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  propLogic14 _ _ fact292 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1812 : ¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1811 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1813 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3526 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3527 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic68 _ _ _ fact1615 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1814 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1813 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1815 : ¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic19 _ _ _ fact1052 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1816 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic6 _ _ fact1797 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1817 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic58 _ _ _ fact1816 fact305 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1818 : T0Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic24 _ _ _ fact1054 fact1817 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1819 : ¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic19 _ _ _ fact1359 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1820 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3542 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition1769
  have _h3543 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition222
  propLogic83 _ _ _ _ _ fact1614 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1821 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic31 _ _ _ fact1820 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1822 : BaireSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1384 fact640 («conditional_rule.sum-baire» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1823 : TopologyByExample.CoreCompactSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1394 fact650 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1824 : Countable (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1403 fact651 («conditional_rule.sum-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1825 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ fact969 («conditional_rule.closed-extension-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1826 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic30 _ _ _ fact1825 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1827 : ¬(TopologyByExample.DSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic30 _ _ _ fact1826 («conditional_rule.sum-d-space» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1828 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ fact1342 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1829 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic6 _ _ fact1401 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1830 : FirstCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1828 fact1829 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1831 : FirstCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1830 fact654 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1832 : SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ fact1341 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1833 : SecondCountableTopology ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic84 _ _ _ fact1832 fact1401 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1834 : SecondCountableTopology (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1833 fact664 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1835 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic21 _ _ fact973 («conditional_rule.closed-extension-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1836 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic30 _ _ _ fact1835 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1837 : ¬(TopologyByExample.TDSpace (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic30 _ _ _ fact1836 («conditional_rule.sum-t-d» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1838 : T0Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic84 _ _ _ fact1420 fact665 («conditional_rule.sum-t0» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1839 : ¬(T1Space (((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic32 _ _ _ fact670 («conditional_rule.sum-t1» (X := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1840 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic23 _ _ _ fact1217 fact1220 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1841 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact640 fact1840 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1842 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1841 fact1738 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1843 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1844 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact643 fact1843 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1845 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact827 fact698 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1846 : TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1844 fact1845 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1847 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact704 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1848 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic32 _ _ _ fact1847 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1849 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact654 fact1232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1850 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1849 fact1750 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1851 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact663 fact1237 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1852 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1851 fact1754 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1853 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact664 fact1206 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1854 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1853 fact1756 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1855 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact712 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1856 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic32 _ _ _ fact1855 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1857 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic84 _ _ _ fact665 fact1205 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1858 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic84 _ _ _ fact1857 fact1758 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1859 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact711 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1860 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic32 _ _ _ fact1859 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace))) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1861 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1862 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  have _h3624 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h3625 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic73 _ _ _ _ _ _ _ fact1092 fact1027 fact1029 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1863 : BaireSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic24 _ _ _ fact1861 fact1862 («conditional_rule.sum-baire» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1864 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact1095 fact1034 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1865 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic24 _ _ _ fact442 fact1864 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1866 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact361 fact1037 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1867 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic24 _ _ _ fact450 fact1866 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1868 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h3640 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3641 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3640
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3641
  (by
    let X := ℝ
    let h_continuum := h3640
    let h_uncountable := h3641
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact1869 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h3643 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h3644 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h3643
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h3644
  have h3645 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h3643
    let h_uncountable := h3644
    exact (inferInstance))
  let : Infinite ℝ := h3645
  (by
    let X := ℝ
    let h_continuum := h3643
    let h_uncountable := h3644
    let h_infinite := h3645
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1870 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic36 _ _ _ _ fact372 fact1868 fact1869 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact1871 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3647 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h3648 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic30 _ _ _ fact1870 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1872 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic31 _ _ _ fact1871 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1873 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact373 fact1354 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1874 : TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic24 _ _ _ fact461 fact1873 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1875 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3657 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h3658 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1052 («conditional_rule.product-t-d» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1876 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic31 _ _ _ fact1875 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1877 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic23 _ _ _ fact412 fact1054 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1878 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  propLogic24 _ _ _ fact495 fact1877 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1879 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))) :=
  have _h3667 : Nonempty (CofiniteTopology ℝ) := condition343
  have _h3668 : Nonempty TopologyByExample.SpecRealSpace := condition1020
  propLogic32 _ _ _ fact1359 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1880 : ¬(T1Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace)))) :=
  propLogic31 _ _ _ fact1879 («conditional_rule.sum-t1» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.SpecRealSpace))))
theorem fact1881 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact808 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1882 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact813 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1883 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic69 _ _ _ fact835 fact700 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1884 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact705 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1885 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact707 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1886 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic66 _ _ _ fact807 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1887 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact714 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1888 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1889 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic68 _ _ _ fact717 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1890 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3691 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  have _h3692 : Nonempty (WithDiscreteTopology ℝ) := condition1252
  propLogic67 _ _ _ _ _ fact893 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1891 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic31 _ _ _ fact1890 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1892 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact904 fact1259 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1893 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact854 fact1892 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1894 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic70 _ _ _ _ _ fact912 fact1444 fact1249 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1895 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact867 fact1894 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1896 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3705 : Nonempty TopologyByExample.PosetTwoZeros := condition1209
  propLogic14 _ _ fact1262 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1897 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic31 _ _ _ fact1896 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1898 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact927 fact1264 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1899 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic24 _ _ _ fact806 fact1898 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1900 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1737 fact1642 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1901 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1643 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1902 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1743 fact1644 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1903 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1645 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1904 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact854 fact1646 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1905 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact867 fact1647 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1906 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact853 fact1648 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1907 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1649 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1908 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact806 fact1650 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1909 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic31 _ _ _ fact1651 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1910 : BaireSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1911 : TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1912 : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_weaklyLocallyCompactSpace
theorem fact1913 : ¬(CompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1912 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1914 : ¬(LocallyCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1912 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1915 : ¬(PrespectralSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1914 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1916 : Countable TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1917 : T1Space TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1918 : TopologyByExample.DSpace TopologyByExample.UltrafilterCofinite :=
  propLogic6 _ _ fact1917 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1919 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic130 _ _ _ _ _ fact1916 fact1911 fact1918 fact1914 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1920 : ¬(DiscreteTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1912 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1921 : ¬(Finite TopologyByExample.UltrafilterCofinite) :=
  propLogic3 _ _ fact1913 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1922 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_wellFilteredSpace
theorem fact1923 : ¬(TopologyByExample.KCSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1922 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1924 : ¬(T2Space TopologyByExample.UltrafilterCofinite) :=
  propLogic3 _ _ fact1923 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1925 : ¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic131 _ _ _ _ _ fact1917 fact1911 fact1910 fact1924 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1926 : ¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1922 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1927 : T0Space TopologyByExample.UltrafilterCofinite :=
  propLogic6 _ _ fact1917 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1928 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact1929 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact1930 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact1931 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact1928 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact1932 : ¬(Countable unitInterval) :=
  propLogic51 _ _ _ fact1929 fact1931 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (unitInterval)))
theorem fact1933 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact1934 : T2Space unitInterval :=
  propLogic10 _ _ fact1933 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact1935 : T1Space unitInterval :=
  propLogic6 _ _ fact1934 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact1936 : TopologyByExample.DSpace unitInterval :=
  propLogic6 _ _ fact1935 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (unitInterval)))
theorem fact1937 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact1938 : FirstCountableTopology unitInterval :=
  propLogic6 _ _ fact1933 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (unitInterval)))
theorem fact1939 : TopologyByExample.KCSpace unitInterval :=
  propLogic6 _ _ fact1934 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (unitInterval)))
theorem fact1940 : SecondCountableTopology unitInterval :=
  propLogic10 _ _ fact1937 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact1941 : TopologyByExample.TDSpace unitInterval :=
  propLogic6 _ _ fact1935 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (unitInterval)))
theorem fact1942 : T0Space unitInterval :=
  propLogic6 _ _ fact1935 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared03
