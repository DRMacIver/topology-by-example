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
public import TopologyByExample.Spaces.BranchingChains
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CodedCylinderSpace
public import TopologyByExample.Spaces.CofiniteLeftRayRat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.ConcentricCircles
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
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.Pseudocircle
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.Tangora
public import TopologyByExample.Spaces.TangoraConnected
public import TopologyByExample.Spaces.TangoraProperties
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.UltrafilterCofinite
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
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
public import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
public import TopologyByExample.Theorems.ScatteredGaps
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
theorem fact0 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_coreCompact
theorem fact1 : ¬(LocallyCompactSpace TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact2 : ¬(AlexandrovDiscrete TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact3 : ¬(TopologyByExample.CSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact4 : ¬(TopologyByExample.BSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact5 : ¬(BaireSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_baire
theorem fact6 : TopologyByExample.CoherentSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact7 : ¬(CompactSpace TopologyByExample.BranchingChains.Point) := TopologyByExample.BranchingChains.not_compact
theorem fact8 : ¬(PrespectralSpace TopologyByExample.BranchingChains.Point) :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact9 : Countable TopologyByExample.BranchingChains.Point := inferInstance
theorem fact10 : TopologyByExample.SoberSpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact11 : T0Space TopologyByExample.BranchingChains.Point :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.sober-implies-t0» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact12 : TopologyByExample.WellFilteredSpace TopologyByExample.BranchingChains.Point :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact13 : TopologyByExample.DSpace TopologyByExample.BranchingChains.Point :=
  propLogic3 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact14 : ¬(Finite TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact15 : TopologyByExample.ScottTopologySpace TopologyByExample.BranchingChains.Point := inferInstance
theorem fact16 : ¬(FirstCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic4 _ _ _ _ fact9 fact15 fact1 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact17 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact18 : ¬(SecondCountableTopology TopologyByExample.BranchingChains.Point) :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact19 : ¬(TopologyByExample.TDSpace TopologyByExample.BranchingChains.Point) :=
  propLogic5 _ _ _ fact15 fact2 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.BranchingChains.Point)))
theorem fact20 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact21 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact22 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact23 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact22 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact24 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic7 _ _ fact23 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition25 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h37 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h37
theorem fact26 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h38 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition25
  propLogic8 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact27 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic7 _ _ fact26 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact28 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact29 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact30 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact29 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact31 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact30 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact32 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact33 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact28 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact34 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact33 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact35 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact36 : T2Space ℚ :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact37 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic10 _ _ fact36 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact38 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact37 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact39 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact38 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact40 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact41 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact40 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact42 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact21 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact43 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact42 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact44 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact43 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact45 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic9 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact46 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ _ fact45 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact47 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact20 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact48 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact47 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact49 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact50 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact49 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact51 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact50 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact52 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic9 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact53 : RegularSpace ℚ :=
  propLogic2 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact54 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic13 _ _ _ fact36 fact53 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact55 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact56 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic3 _ _ _ fact52 fact55 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact57 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact56 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact58 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact57 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact59 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact60 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact61 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact60 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact62 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact61 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact63 : Countable ℚ := inferInstance
theorem fact64 : FirstCountableTopology ℚ :=
  propLogic12 _ _ fact35 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact65 : SecondCountableTopology ℚ :=
  propLogic14 _ _ _ fact63 fact64 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact66 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic12 _ _ fact65 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact67 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic12 _ _ fact66 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact68 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact67 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact69 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact68 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact70 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact71 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact70 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact72 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact71 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact73 : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact74 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic15 _ _ fact35 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact75 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic5 _ _ _ fact74 fact22 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact76 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact75 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact77 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact76 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact78 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact79 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact80 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact81 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact21 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact82 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic6 _ _ fact81 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact83 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact74 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact84 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ _ fact83 fact57 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact85 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact54 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact86 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact85 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact87 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact52 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact88 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact87 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact89 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic5 _ _ _ fact45 fact27 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact90 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact55 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact91 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic11 _ _ fact90 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact92 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic17 _ _ _ fact46 fact73 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact93 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact94 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition95 : Nonempty TopologyByExample.Telophase := by
  have h167 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h167
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition96 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h169 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h169
theorem fact97 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h168 : Nonempty TopologyByExample.Telophase := condition95
  have _h170 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact94 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact98 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic19 _ _ fact97 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact99 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact100 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact101 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h177 : Nonempty TopologyByExample.Telophase := condition95
  have _h178 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact100 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact102 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact101 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact103 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact104 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h185 : Nonempty TopologyByExample.Telophase := condition95
  have _h186 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact99 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact105 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact104 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact106 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact107 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h191 : Nonempty TopologyByExample.Telophase := condition95
  have _h192 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic21 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact108 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact107 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact109 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact110 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact111 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact110 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact112 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact109 fact111 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact113 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact112 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact114 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact115 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h203 : Nonempty TopologyByExample.Telophase := condition95
  have _h204 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact114 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact116 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact115 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact117 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact118 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact117 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact119 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact120 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact119 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact121 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact120 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact122 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact118 fact121 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact123 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact122 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact124 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact125 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact124 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact126 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact127 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic25 _ _ _ fact125 fact126 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact128 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h223 : Nonempty TopologyByExample.Telophase := condition95
  have _h224 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact127 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact129 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact128 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact130 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact131 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact132 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact133 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact134 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact131 fact133 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact135 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact134 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact136 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact137 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h237 : Nonempty TopologyByExample.Telophase := condition95
  have _h238 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact136 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact138 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact137 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact139 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h243 : Nonempty TopologyByExample.Telophase := condition95
  propLogic7 _ _ fact93 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact140 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact139 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition141 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := by
  have h248 : Nonempty TopologyByExample.Telophase := condition95
  let : Nonempty TopologyByExample.Telophase := h248
  have h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  let : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := h249
  have h247 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := inferInstance
  exact h247
theorem fact142 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h250 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition141
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact143 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact144 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h256 : Nonempty TopologyByExample.Telophase := condition95
  have _h257 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact143 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact144 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact146 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact147 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h262 : Nonempty TopologyByExample.Telophase := condition95
  have _h263 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact146 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic27 _ _ _ fact147 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact149 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact150 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h270 : Nonempty TopologyByExample.Telophase := condition95
  propLogic7 _ _ fact149 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact151 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact150 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact152 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact153 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact154 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h277 : Nonempty TopologyByExample.Telophase := condition95
  have _h278 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact153 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact155 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact154 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact156 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic12 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact157 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact158 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact159 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact158 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact160 : T0Space TopologyByExample.Telophase :=
  propLogic12 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact161 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic12 _ _ fact132 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact162 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact160 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact163 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact162 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact164 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h298 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition141
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact165 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h301 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition141
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact166 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h305 : Nonempty TopologyByExample.Telophase := condition95
  have _h306 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact152 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact167 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact166 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact168 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h310 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition141
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact169 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic7 _ _ fact22 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact170 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact29 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact171 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact172 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact28 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact173 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact37 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact174 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact59 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact175 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact42 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact176 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact20 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact177 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact49 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact178 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact56 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact179 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact60 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact180 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h335 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition25
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact181 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact21 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact182 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact70 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact183 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic16 _ _ _ fact74 fact56 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact184 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact54 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact185 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic6 _ _ fact75 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact186 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact52 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact187 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h350 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition25
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact188 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h353 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition25
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact189 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic11 _ _ fact55 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact190 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h358 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition25
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact191 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact192 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact193 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact192 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact194 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact193 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact195 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic19 _ _ fact194 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact196 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact192 («conditional_rule.sum-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact197 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact196 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact198 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact199 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact200 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact201 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic29 _ _ _ fact200 fact193 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact202 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact201 («conditional_rule.sum-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact203 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact202 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact204 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact205 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact204 («conditional_rule.sum-coherent» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact206 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact205 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact207 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h392 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h392
  have h393 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h392
    exact (inferInstance))
  let : Nonempty Bool := h393
  (by
    let I := Bool
    let h_nontrivial := h392
    let h_nonempty := h393
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact208 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact207 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact209 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact208 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact210 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact209 («conditional_rule.sum-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact211 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact210 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact212 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact191 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact213 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact212 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact214 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact215 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact214 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact216 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact217 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact216 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact218 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact219 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact218 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact220 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact221 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact222 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact223 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact222 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact224 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact219 fact223 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact225 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact215 fact224 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact226 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic23 _ _ fact225 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact227 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact228 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact227 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact229 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact230 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic25 _ _ _ fact228 fact229 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact231 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact230 («conditional_rule.sum-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact232 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact231 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact233 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact234 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact235 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact236 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact237 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact235 fact236 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact238 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact233 fact237 («conditional_rule.sum-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact239 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic23 _ _ fact238 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact240 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact241 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.finite-implies-anticompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact242 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact241 («conditional_rule.sum-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact243 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact242 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact244 : FirstCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
theorem fact245 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h459 : Countable ℕ := inferInstance
  let : Countable ℕ := h459
  (by
    let X := ℕ
    let h_countable := h459
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact246 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact247 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact248 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic31 _ _ _ fact247 fact221 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact249 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact248 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact250 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact246 fact249 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact251 : FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact244 fact250 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact252 : FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic23 _ _ fact251 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition253 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h471 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h471
  have h472 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h471
    exact (inferInstance))
  let : Nonempty Bool := h472
  have h470 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h471
    let h_nonempty := h472
    exact (inferInstance))
  exact h470
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition254 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := by
  have h473 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  let : Nonempty (TopologyByExample.LineWithOrigins Bool) := h473
  have h469 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := inferInstance
  exact h469
theorem fact255 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h474 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition254
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact256 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact257 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact256 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact258 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact257 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic29 _ _ _ fact200 fact193 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact260 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic28 _ _ _ fact259 («conditional_rule.sum-scott» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact261 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic27 _ _ _ fact260 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact262 : SecondCountableTopology (TopologyByExample.LineWithOrigins Bool) :=
  have h491 : Finite Bool := inferInstance
  let : Finite Bool := h491
  have h492 : Countable Bool := (by
    let I := Bool
    let h_finite := h491
    exact (inferInstance))
  let : Countable Bool := h492
  (by
    let I := Bool
    let h_finite := h491
    let h_countable := h492
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
theorem fact263 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact245 fact248 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact264 : SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact262 fact263 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact265 : SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic23 _ _ fact264 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact266 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact267 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition268 : Nonempty (CofiniteTopology ℕ) := by
  have h503 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h503
  have h502 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h503
    exact (inferInstance))
  exact h502
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition269 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h505 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h505
theorem fact270 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h504 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h506 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact267 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact271 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic33 _ _ _ fact270 («conditional_rule.sum-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact272 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact271 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact273 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact274 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h513 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h514 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic34 _ _ _ fact273 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact275 : ¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic33 _ _ _ fact274 («conditional_rule.sum-t-d» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact276 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact275 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact277 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic12 _ _ fact199 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact278 : T0Space (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact279 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact280 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact281 : T0Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic30 _ _ _ fact277 fact280 («conditional_rule.sum-t0» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact282 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic23 _ _ fact281 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact283 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h529 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition254
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact284 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h532 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition254
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact285 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) :=
  have _h537 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h538 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic35 _ _ _ _ _ fact266 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact286 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic33 _ _ _ fact285 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
theorem fact287 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  propLogic20 _ _ fact286 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
theorem fact288 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) :=
  have _h543 : Nonempty ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) := condition254
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition289 : Nonempty TopologyByExample.NatUpperSpace := by
  have h549 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h549
theorem fact290 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h548 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h550 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact94 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact291 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact290 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact292 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact291 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact293 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h557 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h558 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact100 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact294 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact293 («conditional_rule.sum-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact295 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact294 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact296 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact297 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h567 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h568 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact99 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact298 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact297 («conditional_rule.sum-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact299 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact298 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact300 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact301 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact302 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact301 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact303 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact304 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact305 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact304 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact306 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact111 fact305 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact307 : CompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact303 fact306 («conditional_rule.sum-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact308 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact307 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact309 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact310 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact311 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic12 _ _ fact310 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact312 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact313 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact314 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact313 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact315 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact121 fact314 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact316 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact311 fact315 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact317 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact316 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact318 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact319 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact320 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact321 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact319 fact320 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact322 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact318 fact321 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact323 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact322 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact324 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact325 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h607 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h608 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic34 _ _ _ fact324 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact326 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact325 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact327 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact326 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact328 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact329 : ¬(Finite ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact328 («conditional_rule.sum-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact330 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact329 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact331 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h619 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic7 _ _ fact93 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact332 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact331 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact333 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact332 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition334 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h625 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h625
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition335 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h626 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  let : Nonempty TopologyByExample.PosetTwoZeros := h626
  have h624 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h624
theorem fact336 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h627 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition335
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact337 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact120 fact313 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact338 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact310 fact337 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact339 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact338 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact340 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact341 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact340 («conditional_rule.sum-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact342 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact341 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact343 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h644 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h645 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic35 _ _ _ _ _ fact146 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact344 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact343 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact344 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact346 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h652 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic7 _ _ fact149 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact347 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact346 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact348 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact347 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact349 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h659 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h660 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact153 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact350 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact349 («conditional_rule.sum-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact351 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact350 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact352 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact353 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact354 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact355 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic36 _ _ _ fact354 fact312 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact356 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact157 fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact357 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact353 fact356 («conditional_rule.sum-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact358 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact357 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact359 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact360 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact161 fact354 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact361 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact359 fact360 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact362 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact361 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact363 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h683 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition335
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact364 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h686 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition335
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact365 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h691 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h692 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic35 _ _ _ _ _ fact152 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact366 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact365 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact366 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact368 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h697 : Nonempty ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition335
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.PosetTwoZeros) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact369 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h704 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h705 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h704
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h705
  (by
    let X := ℝ
    let h_continuum := h704
    let h_uncountable := h705
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact370 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition371 : Nonempty (CofiniteTopology ℝ) := by
  have h708 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h709 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h708
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h709
  have h710 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h708
    let h_uncountable := h709
    exact (inferInstance))
  let : Infinite ℝ := h710
  have h707 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h708
    let h_uncountable := h709
    let h_infinite := h710
    exact (inferInstance))
  exact h707
theorem fact372 : ¬(AlexandrovDiscrete ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h711 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h712 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact370 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact373 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact372 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact374 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic19 _ _ fact373 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact375 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact376 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact375 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact377 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact378 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact379 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic37 _ _ _ fact376 fact378 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact380 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact379 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact381 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h728 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h729 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact380 («conditional_rule.product-b-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact382 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact381 («conditional_rule.sum-b-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact383 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact382 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact384 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact385 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h738 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h739 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact379 («conditional_rule.product-c-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact386 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact385 («conditional_rule.sum-c-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact387 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact386 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact388 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact106 («conditional_rule.sum-coherent» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact389 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact388 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact390 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact391 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact390 fact305 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact392 : CompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact109 fact391 («conditional_rule.sum-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact393 : CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact392 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact394 : ¬(PrespectralSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact114 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact395 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact394 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact396 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact397 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact396 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact398 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact397 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact399 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact398 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact400 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact399 fact314 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact401 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact118 fact400 («conditional_rule.sum-core-compact» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact402 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact401 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact403 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h775 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h776 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h775
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h776
  (by
    let X := ℝ
    let h_continuum := h775
    let h_uncountable := h776
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact404 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h778 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h779 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h778
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h779
  have h780 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h778
    let h_uncountable := h779
    exact (inferInstance))
  let : Infinite ℝ := h780
  (by
    let X := ℝ
    let h_continuum := h778
    let h_uncountable := h779
    let h_infinite := h780
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact405 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic38 _ _ _ _ fact375 fact403 fact404 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact406 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h782 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h783 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact405 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact407 : ¬(Countable ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact406 («conditional_rule.sum-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact408 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact407 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact409 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h790 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h791 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic34 _ _ _ fact324 («conditional_rule.product-d-space» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact410 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact409 («conditional_rule.sum-d-space» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact411 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact410 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact412 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact413 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact414 : ¬(Finite ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h802 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h803 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact413 («conditional_rule.product-finite» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact415 : ¬(Finite ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact414 («conditional_rule.sum-finite» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact416 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact415 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact417 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h810 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic7 _ _ fact369 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact418 : ¬(FirstCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact417 («conditional_rule.sum-first-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact419 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact418 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition420 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := by
  have h816 : Nonempty TopologyByExample.Telophase := condition95
  let : Nonempty TopologyByExample.Telophase := h816
  have h815 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h815
theorem fact421 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h817 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic8 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact422 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic28 _ _ _ fact143 («conditional_rule.sum-noetherian» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact423 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact422 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact424 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact375 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact425 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic29 _ _ _ fact424 fact370 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact426 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h830 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h831 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic35 _ _ _ _ _ fact425 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact427 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact426 («conditional_rule.sum-scott» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact428 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact427 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact429 : ¬(SecondCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h838 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic7 _ _ fact412 («conditional_rule.product-second-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact430 : ¬(SecondCountableTopology ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact429 («conditional_rule.sum-second-countable» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact431 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact430 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact432 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h845 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h846 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact378 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact433 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact432 («conditional_rule.sum-sober» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact434 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact433 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact435 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact424 fact355 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact436 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact156 fact435 («conditional_rule.sum-t-d» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact437 : TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact436 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact438 : T0Space (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact375 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact439 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact438 fact354 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact440 : T0Space ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  propLogic30 _ _ _ fact160 fact439 («conditional_rule.sum-t0» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact441 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact440 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact442 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h865 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact443 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h868 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic8 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact444 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h873 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h874 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic35 _ _ _ _ _ fact377 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact445 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic33 _ _ _ fact444 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.Telophase)) (Y := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact446 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact445 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact447 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))) :=
  have _h879 : Nonempty ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) := condition420
  propLogic8 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.Telophase) ⊕ ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)))))
theorem fact448 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact449 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact450 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h885 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h886 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h885
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h885
    let h_countable_bounded := h886
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact451 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact452 : TopologyByExample.CoherentSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_coherentSpace
theorem fact453 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h890 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h890
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact454 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact449 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact455 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact456 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact458 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact459 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic17 _ _ _ fact456 fact458 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact460 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact459 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact461 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact448 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact462 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact461 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact463 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact464 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h909 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h909
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h909
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact465 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic39 _ _ _ _ fact463 fact448 fact464 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact466 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact467 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  have h913 : ¬WellFoundedGT (Set.Icc (0 : ℚ) 1) := TopologyByExample.ClosedRayTopologies.rationalsIcc_not_wellFoundedGT
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h913
    exact (TopologyByExample.ClosedRayTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact468 : ¬(Finite (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact463 fact467 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact469 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact464 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact470 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic41 _ _ _ fact463 fact466 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact471 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact472 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact473 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact474 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic36 _ _ _ fact463 fact448 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact475 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact466 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact476 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact475 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact477 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact460 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact478 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact479 : ¬(LocallyCompactSpace ℚ) :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact480 : ¬(LocallyCompactSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact479 («conditional_rule.cofinite-point-locally-compact» (X := (ℚ)))
theorem fact481 : ¬(AlexandrovDiscrete (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact482 : ¬(PrespectralSpace ℚ) :=
  propLogic1 _ _ fact479 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact483 : ¬(PrespectralSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact482 («conditional_rule.cofinite-point-compact-open-basis» (X := (ℚ)))
theorem fact484 : ¬(TopologyByExample.BSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact483 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact485 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact486 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic2 _ _ fact485 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact487 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic2 _ _ fact486 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact488 : SigmaCompactSpace ℚ :=
  propLogic2 _ _ fact63 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact489 : ¬(BaireSpace ℚ) :=
  propLogic42 _ _ _ _ _ fact487 fact488 fact36 fact479 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
theorem fact490 : ¬(BaireSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact489 («conditional_rule.cofinite-point-baire» (X := (ℚ)))
theorem fact491 : ¬(TopologyByExample.CSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact492 : TopologyByExample.KCSpace ℚ :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact493 : T1Space ℚ :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact494 : FrechetUrysohnSpace ℚ :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℚ)))
theorem fact495 : ¬(DiscreteTopology ℚ) :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact496 : ¬(TopologyByExample.SequentiallyDiscreteSpace ℚ) :=
  propLogic5 _ _ _ fact494 fact495 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (ℚ)))
theorem fact497 : ¬(TopologyByExample.AnticompactSpace ℚ) :=
  propLogic40 _ _ _ fact493 fact496 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℚ)))
theorem fact498 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic43 _ _ _ fact492 fact497 («conditional_rule.cofinite-point-coherent-kc-implies-anticompact» (X := (ℚ)))
theorem fact499 : CompactSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic9 _ («conditional_rule.cofinite-point-compact» (X := (ℚ)))
theorem fact500 : TopologyByExample.SoberSpace ℚ :=
  propLogic12 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact501 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic44 _ _ _ fact500 fact479 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact502 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact501 («conditional_rule.cofinite-point-core-compact» (X := (ℚ)))
theorem fact503 : Countable (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic11 _ _ fact63 («conditional_rule.cofinite-point-countable» (X := (ℚ)))
theorem fact504 : T1Space (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic11 _ _ fact493 («conditional_rule.cofinite-point-t1» (X := (ℚ)))
theorem fact505 : TopologyByExample.DSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic12 _ _ fact504 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact506 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact507 : ¬(Finite ℚ) :=
  propLogic0 _ _ fact506 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact508 : ¬(Finite (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact507 («conditional_rule.cofinite-point-finite» (X := (ℚ)))
theorem fact509 : FirstCountableTopology (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic45 _ _ _ _ fact63 fact64 («conditional_rule.cofinite-point-first-countable» (X := (ℚ)))
theorem fact510 : ¬(TopologyByExample.KCSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic46 _ _ fact495 («conditional_rule.cofinite-point-kc» (X := (ℚ)))
theorem fact511 : ¬(CompactSpace ℚ) :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact512 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact513 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic6 _ _ fact512 («conditional_rule.cofinite-point-noetherian» (X := (ℚ)))
theorem fact514 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic47 _ _ _ _ fact503 fact509 fact480 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact515 : SecondCountableTopology (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic14 _ _ _ fact503 fact509 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact516 : TopologyByExample.SoberSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic11 _ _ fact500 («conditional_rule.cofinite-point-sober» (X := (ℚ)))
theorem fact517 : TopologyByExample.TDSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic12 _ _ fact504 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact518 : T0Space ℚ :=
  propLogic12 _ _ fact493 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact519 : T0Space (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic11 _ _ fact518 («conditional_rule.cofinite-point-t0» (X := (ℚ)))
theorem fact520 : ¬(T2Space (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic46 _ _ fact495 («conditional_rule.cofinite-point-t2» (X := (ℚ)))
theorem fact521 : ¬(TotallySeparatedSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic0 _ _ fact520 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact522 : TopologyByExample.WellFilteredSpace (TopologyByExample.CofinitePoint (ℚ)) :=
  propLogic2 _ _ fact516 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact523 : ¬(ZeroDimensionalSpace (TopologyByExample.CofinitePoint (ℚ))) :=
  propLogic48 _ _ _ fact519 fact521 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CofinitePoint (ℚ))))
theorem fact524 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact525 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic12 _ _ fact396 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact526 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic1 _ _ fact377 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact527 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h1022 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1023 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1022
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1023
  have h1024 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1022
    let h_uncountable := h1023
    exact (inferInstance))
  let : Infinite ℝ := h1024
  (by
    let X := ℝ
    let h_continuum := h1022
    let h_uncountable := h1023
    let h_infinite := h1024
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact528 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact527 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact529 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic48 _ _ _ fact438 fact528 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact530 : T1Space TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact531 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic11 _ _ fact530 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact532 : LocallyCompactSpace TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact533 : ¬(PrespectralSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_prespectralSpace
theorem fact534 : ¬(ZeroDimensionalSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic5 _ _ _ fact532 fact533 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact535 : ¬(DiscreteTopology TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact534 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact536 : ¬(DiscreteTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact535 («conditional_rule.alexandroff-duplicate-discrete» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact537 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic40 _ _ _ fact531 fact536 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact538 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact533 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact539 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic1 _ _ fact538 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact540 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact541 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic12 _ _ fact531 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact542 : Countable TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact543 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic49 _ _ _ _ fact542 fact532 fact533 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact544 : ¬(TopologyByExample.SoberSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact545 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic7 _ _ fact544 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact546 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic37 _ _ _ fact541 fact545 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact547 : TopologyByExample.CoreCompactSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact532 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact548 : TopologyByExample.DSpace TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact549 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic50 _ _ _ _ _ fact542 fact547 fact548 fact533 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-compact-open-basis» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact550 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic7 _ _ fact549 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact551 : ¬(CompactSpace TopologyByExample.CofiniteLeftRayRat) := TopologyByExample.CofiniteLeftRayRat.not_compactSpace
theorem fact552 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact551 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact553 : ¬(CompletelyRegularSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic51 _ _ _ fact542 fact534 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact554 : ¬(CompletelyRegularSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact553 («conditional_rule.alexandroff-duplicate-completely-regular» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact555 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic11 _ _ fact547 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact556 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic11 _ _ fact542 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact557 : ¬(Finite TopologyByExample.CofiniteLeftRayRat) :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact558 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact557 («conditional_rule.alexandroff-duplicate-finite» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact559 : SecondCountableTopology TopologyByExample.CofiniteLeftRayRat := inferInstance
theorem fact560 : FirstCountableTopology TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact559 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact561 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic52 _ _ _ fact530 fact560 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact562 : ¬(TopologyByExample.KCSpace TopologyByExample.CofiniteLeftRayRat) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact563 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact562 («conditional_rule.alexandroff-duplicate-kc-space» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact564 : LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic11 _ _ fact532 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact565 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact566 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic12 _ _ fact531 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic29 _ _ _ fact566 fact537 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact568 : SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic14 _ _ _ fact556 fact561 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact569 : T0Space TopologyByExample.CofiniteLeftRayRat :=
  propLogic12 _ _ fact530 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact570 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat) :=
  propLogic11 _ _ fact569 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact571 : ¬(T2Space TopologyByExample.CofiniteLeftRayRat) :=
  propLogic53 _ _ _ _ fact542 fact532 fact534 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-zero-dimensional» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact572 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact571 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact573 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic6 _ _ fact543 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (TopologyByExample.CofiniteLeftRayRat)))
theorem fact574 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)) :=
  propLogic0 _ _ fact554 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CofiniteLeftRayRat)))
theorem fact575 : T2Space TopologyByExample.Helly.Space := inferInstance
theorem fact576 : T1Space TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact575 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Helly.Space)))
theorem fact577 : TopologicalSpace.SeparableSpace TopologyByExample.Helly.Space := inferInstance
theorem fact578 : ∀ S : Set (Set TopologyByExample.Helly.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic12 _ _ fact577 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Helly.Space)))
theorem fact579 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.Helly.Space) := TopologyByExample.CompactHausdorff.helly_not_hereditarilySeparable
theorem fact580 : ¬(Countable TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact579 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact581 : ¬(DiscreteTopology TopologyByExample.Helly.Space) :=
  propLogic41 _ _ _ fact578 fact580 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.Helly.Space)) (h1 := h1))
theorem fact582 : ¬(AlexandrovDiscrete TopologyByExample.Helly.Space) :=
  propLogic40 _ _ _ fact576 fact581 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Helly.Space)))
theorem fact583 : TopologyByExample.TDSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact576 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Helly.Space)))
theorem fact584 : ¬(TopologyByExample.CSpace TopologyByExample.Helly.Space) :=
  propLogic29 _ _ _ fact583 fact582 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact585 : ¬(TopologyByExample.BSpace TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Helly.Space)))
theorem fact586 : CompactSpace TopologyByExample.Helly.Space := inferInstance
theorem fact587 : TopologyByExample.KCSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact575 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Helly.Space)))
theorem fact588 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.Helly.Space := TopologyByExample.Helly.locallyArcConnectedSpace
theorem fact589 : LocallyPathConnectedSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact588 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact590 : LocallyConnectedSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact589 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Helly.Space)))
theorem fact591 : ¬(CompletelyNormalSpace TopologyByExample.Helly.Space) := TopologyByExample.Helly.not_completelyNormalSpace
theorem fact592 : ¬(PerfectlyNormalSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact591 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact593 : ¬(ZeroDimensionalSpace TopologyByExample.Helly.Space) :=
  propLogic17 _ _ _ fact590 fact592 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact594 : ¬(PrespectralSpace TopologyByExample.Helly.Space) :=
  propLogic51 _ _ _ fact587 fact593 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Helly.Space)))
theorem fact595 : WeaklyLocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic2 _ _ fact586 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact596 : RegularSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ _ fact575 fact595 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Helly.Space)))
theorem fact597 : LocallyCompactSpace TopologyByExample.Helly.Space :=
  propLogic3 _ _ _ fact596 fact595 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact598 : TopologyByExample.CoreCompactSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact597 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Helly.Space)))
theorem fact599 : TopologyByExample.DSpace TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact576 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Helly.Space)))
theorem fact600 : ¬(SecondCountableTopology TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact579 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Helly.Space)))
theorem fact601 : ¬(Finite TopologyByExample.Helly.Space) :=
  propLogic1 _ _ fact600 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.Helly.Space)))
theorem fact602 : FirstCountableTopology TopologyByExample.Helly.Space := inferInstance
theorem fact603 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.Helly.Space) :=
  propLogic54 _ _ _ fact575 fact591 (fun _ _ ↦ «conditional_rule.hereditarily-paracompact-t2-implies-completely-normal» (X := (TopologyByExample.Helly.Space)))
theorem fact604 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Helly.Space) :=
  propLogic0 _ _ fact603 (fun _ ↦ «conditional_rule.noetherian-implies-hereditarily-paracompact» (X := (TopologyByExample.Helly.Space)))
theorem fact605 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Helly.Space) :=
  propLogic29 _ _ _ fact583 fact582 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Helly.Space)))
theorem fact606 : T0Space TopologyByExample.Helly.Space :=
  propLogic12 _ _ fact576 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Helly.Space)))
theorem fact607 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
theorem fact608 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact609 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact610 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact609 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact611 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
theorem fact612 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
theorem fact613 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact614 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
theorem fact615 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
theorem fact616 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
theorem fact617 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact618 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
theorem fact619 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic12 _ _ fact618 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact620 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact612 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact621 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
theorem fact622 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic48 _ _ _ fact614 fact607 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact623 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
theorem fact624 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
theorem fact625 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic41 _ _ _ fact624 fact616 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact626 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact627 : T2Space TopologyByExample.OpenLongRay := by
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
    have h1177 : T2Space TopologyByExample.OpenLongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact626 h1178
    exact h1177
theorem fact628 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact627 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact629 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact630 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact627 fact629 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact631 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ _ fact630 fact629 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact632 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact631 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact633 : TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic55 _ _ _ _ fact628 fact632 («conditional_rule.one-point-compactification-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact634 : T1Space TopologyByExample.OpenLongRay :=
  propLogic12 _ _ fact627 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact635 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ fact634 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact636 : TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic12 _ _ fact635 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact637 : TopologyByExample.HomogeneousSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_homogeneous
theorem fact638 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenLongRay := TopologyByExample.OpenProblemSpaceProperties.openLongRay_hfpp
theorem fact639 : T0Space TopologyByExample.OpenLongRay :=
  propLogic31 _ _ _ fact637 fact638 (fun _ _ ↦ «conditional_rule.homogeneous-hfpp-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact640 : T0Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic11 _ _ fact639 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact641 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact642 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h1200 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h1199 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact641 h1200
    exact h1199
theorem fact643 : T1Space TopologyByExample.LongRay :=
  propLogic12 _ _ fact642 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact644 : ¬(PerfectlyNormalSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_perfectlyNormalSpace
theorem fact645 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact646 : ¬(DiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact645 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.LongRay)))
theorem fact647 : ¬(AlexandrovDiscrete TopologyByExample.LongRay) :=
  propLogic40 _ _ _ fact643 fact646 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.LongRay)))
theorem fact648 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact642 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact649 : TopologyByExample.PathPreconnectedSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instPathPreconnectedSpace
theorem fact650 : PreconnectedSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact649 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LongRay)))
theorem fact651 : ¬(IndiscreteTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact644 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.LongRay)))
theorem fact652 : ¬(ZeroDimensionalSpace TopologyByExample.LongRay) :=
  propLogic17 _ _ _ fact650 fact651 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.LongRay)))
theorem fact653 : ¬(PrespectralSpace TopologyByExample.LongRay) :=
  propLogic51 _ _ _ fact648 fact652 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.LongRay)))
theorem fact654 : ¬(TopologyByExample.BSpace TopologyByExample.LongRay) :=
  propLogic1 _ _ fact653 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LongRay)))
theorem fact655 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact656 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact655 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact657 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact658 : RegularSpace TopologyByExample.LongRay :=
  propLogic3 _ _ _ fact642 fact657 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact659 : BaireSpace TopologyByExample.LongRay :=
  propLogic3 _ _ _ fact656 fact658 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
theorem fact660 : TopologyByExample.TDSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact643 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LongRay)))
theorem fact661 : ¬(TopologyByExample.CSpace TopologyByExample.LongRay) :=
  propLogic29 _ _ _ fact660 fact647 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact662 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact648 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact663 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact664 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ _ fact658 fact657 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact665 : TopologyByExample.CoreCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact664 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LongRay)))
theorem fact666 : ¬(∀ S : Set (Set TopologyByExample.LongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.LongRay.not_countableChainCondition
theorem fact667 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact666 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.LongRay)))
theorem fact668 : ¬(Countable TopologyByExample.LongRay) :=
  propLogic1 _ _ fact667 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact669 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic12 _ _ fact643 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
theorem fact670 : ¬(Finite TopologyByExample.LongRay) :=
  propLogic0 _ _ fact663 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact671 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact672 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay) :=
  propLogic0 _ _ fact663 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.LongRay)))
theorem fact673 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay) :=
  propLogic29 _ _ _ fact660 fact647 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LongRay)))
theorem fact674 : ¬(SecondCountableTopology TopologyByExample.LongRay) :=
  propLogic1 _ _ fact667 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.LongRay)))
theorem fact675 : T0Space TopologyByExample.LongRay :=
  propLogic12 _ _ fact643 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LongRay)))
theorem fact676 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact677 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact676 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact678 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact679 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact680 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact681 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact679 fact680 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact682 : PreirreducibleSpace TopologyByExample.OmegaOneSuccScottSpace := TopologyByExample.OmegaOneSuccScottSpace.preirreducibleSpace
theorem fact683 : BaireSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic22 _ _ _ fact681 fact682 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact684 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact685 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic12 _ _ fact684 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact686 : CompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic12 _ _ fact684 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact687 : PrespectralSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact678 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact688 : LocallyCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact679 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact689 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic12 _ _ fact688 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact690 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact691 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact692 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic56 _ _ _ _ fact691 fact684 fact690 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact693 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact690 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact694 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic29 _ _ _ fact684 fact693 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact695 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic14 _ _ _ fact679 fact680 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact696 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact676 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact697 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact698 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact697 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact699 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact698 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact700 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic2 _ _ fact681 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact701 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact692 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact702 : Countable TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact703 : T1Space TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact704 : PreconnectedSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact705 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) := TopologyByExample.CodedCylinderSpace.not_weaklyLocallyCompactSpace
theorem fact706 : ¬(DiscreteTopology TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact707 : ¬(Subsingleton TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic0 _ _ fact706 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact708 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic57 _ _ _ _ fact704 fact703 fact707 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact709 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic58 _ _ _ _ fact702 fact703 fact708 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.CodedCylinderSpace.Point)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition710 : Nonempty TopologyByExample.CodedCylinderSpace.Point := by
  have h1297 : Nonempty TopologyByExample.CodedCylinderSpace.Point := inferInstance
  exact h1297
theorem fact711 : ¬(BaireSpace TopologyByExample.CodedCylinderSpace.Point) :=
  have _h1298 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition710
  propLogic1 _ _ fact709 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact712 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic20 _ _ fact711 («conditional_rule.open-extension-baire» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact713 : SecondCountableTopology TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact714 : FirstCountableTopology TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact713 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact715 : TopologyByExample.CoreCompactSpace TopologyByExample.CodedCylinderSpace.Point := inferInstance
theorem fact716 : TopologyByExample.DSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact703 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact717 : ¬(LocallyCompactSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic1 _ _ fact705 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact718 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic59 _ _ _ _ _ fact714 fact715 fact716 fact717 (fun _ _ _ _ ↦ «conditional_rule.first-countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact719 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic20 _ _ fact718 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact720 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact721 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact715 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact722 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact716 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact723 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact714 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact724 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1320 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition710
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact725 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic20 _ _ fact717 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact726 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact713 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact727 : ¬(TopologyByExample.SoberSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic48 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact728 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic20 _ _ fact727 («conditional_rule.open-extension-sober» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact729 : TopologyByExample.TDSpace TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact703 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact730 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact729 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact731 : T0Space TopologyByExample.CodedCylinderSpace.Point :=
  propLogic12 _ _ fact703 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact732 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point)) :=
  propLogic23 _ _ fact731 («conditional_rule.open-extension-t0» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact733 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1339 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition710
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact734 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  have _h1342 : Nonempty TopologyByExample.CodedCylinderSpace.Point := condition710
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact735 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.CodedCylinderSpace.Point) :=
  propLogic48 _ _ _ fact715 fact717 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact736 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.CodedCylinderSpace.Point))) :=
  propLogic20 _ _ fact735 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.CodedCylinderSpace.Point)))
theorem fact737 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact738 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact122 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact739 : ¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic20 _ _ fact128 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact740 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact134 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact741 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact158 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact742 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic23 _ _ fact162 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact743 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  have _h1361 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat)) := condition141
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.Telophase) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact744 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact745 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact746 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic44 _ _ _ fact744 fact745 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact747 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact746 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact748 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact747 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact749 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact748 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact750 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact751 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic1 _ _ fact750 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact752 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact751 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact753 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact752 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact754 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact753 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact755 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact756 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact757 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact756 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact758 : ¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact757 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact759 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact760 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact759 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact761 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact760 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact762 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact763 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact304 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact764 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact765 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact764 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact766 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact763 fact765 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact767 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact762 fact766 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact768 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact767 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact769 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact770 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact771 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact772 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic12 _ _ fact771 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact773 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact764 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact774 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact773 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact775 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact774 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact776 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact314 fact775 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact777 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact772 fact776 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact778 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact777 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact779 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact780 : Countable TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instCountable
theorem fact781 : Countable ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact320 fact780 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact782 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact779 fact781 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact783 : Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact782 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact784 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact785 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact784 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact786 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact785 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact787 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact788 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact789 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact788 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact790 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact789 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact791 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic24 _ _ _ fact790 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact792 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact791 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact793 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact794 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact795 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact796 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact795 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact797 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact794 fact796 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact798 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact793 fact797 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact799 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact798 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition800 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1455 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1455
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition801 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := by
  have h1456 : Nonempty TopologyByExample.KhalimskyLine := condition800
  let : Nonempty TopologyByExample.KhalimskyLine := h1456
  have h1454 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := inferInstance
  exact h1454
theorem fact802 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1457 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition801
  propLogic8 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact803 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact313 fact774 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact804 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact771 fact803 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact805 : LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact804 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact806 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact789 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact807 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic24 _ _ _ fact806 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact808 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact807 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact809 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact770 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact810 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact809 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact811 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact812 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact810 fact811 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact813 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact814 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact815 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact813 fact814 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact816 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact812 fact815 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact817 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact816 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact818 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact779 fact793 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact819 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic14 _ _ _ fact320 fact794 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact820 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact819 fact795 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact821 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact818 fact820 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact822 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact821 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact823 : PreirreducibleSpace TopologyByExample.NatUpperSpace := TopologyByExample.NatUpperSpace.preirreducibleSpace
theorem fact824 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic5 _ _ _ fact823 fact755 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.NatUpperSpace)))
theorem fact825 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact826 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact825 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact827 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact826 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact828 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact829 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact828 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact830 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact829 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact831 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact832 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact833 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact354 fact744 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact834 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic61 _ _ _ fact832 fact833 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact835 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic23 _ _ fact834 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact836 : ¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1516 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition801
  propLogic8 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact837 : ¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1519 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition801
  propLogic8 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact838 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic41 _ _ _ fact354 fact324 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact839 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact838 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact840 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic18 _ _ _ fact839 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact841 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic20 _ _ fact840 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact842 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  have _h1530 : Nonempty ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) := condition801
  propLogic8 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact843 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact844 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact843 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact845 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact846 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact845 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact847 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact846 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact848 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact849 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact848 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact850 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact849 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact851 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact850 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact852 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact848 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact853 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact852 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact854 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact855 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact854 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact856 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact857 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact856 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact858 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ _ fact855 fact857 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact859 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic23 _ _ fact858 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact860 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic9 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact861 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact844 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact862 : ¬(PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact861 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact863 : ¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact862 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact864 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact865 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact866 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ fact865 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact867 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic62 _ _ _ _ _ fact864 fact857 fact866 fact844 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact868 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact867 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact869 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact868 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact870 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ _ fact247 fact864 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact871 : Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic23 _ _ fact870 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact872 : TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ _ fact236 fact866 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact873 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic23 _ _ fact872 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact874 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact843 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact875 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact874 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact876 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact875 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact877 : ¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact876 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact878 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic63 _ _ _ fact856 fact865 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact879 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact843 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact880 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic29 _ _ _ fact878 fact879 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact881 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic1 _ _ fact880 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact882 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact881 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact883 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact882 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact884 : ¬(LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact844 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact885 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact884 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact886 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact874 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact887 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact886 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact888 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact887 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact889 : ¬(SequentialSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic54 _ _ _ fact878 fact879 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact890 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic25 _ _ _ fact864 fact889 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact891 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact890 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact891 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact893 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic0 _ _ fact881 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact894 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact893 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact895 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact894 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact896 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact897 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact896 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact898 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact897 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact899 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic32 _ _ _ fact273 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact900 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) :=
  propLogic20 _ _ fact899 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact901 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic12 _ _ fact865 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact902 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ _ fact279 fact901 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact903 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic23 _ _ fact902 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact904 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact221 fact236 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact905 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact904 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact906 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic63 _ _ _ fact856 fact865 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact907 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic2 _ _ fact906 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact908 : TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic60 _ _ _ fact905 fact907 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact909 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic23 _ _ fact908 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
theorem fact910 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1655 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1656 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact94 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact911 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1659 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1660 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact100 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact912 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact913 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1663 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1664 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic64 _ _ _ _ _ _ _ fact912 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact914 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1667 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1668 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact99 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact915 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact110 fact854 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact916 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic12 _ _ fact915 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))))
theorem fact917 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic12 _ _ fact854 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact918 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact111 fact917 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact919 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact920 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact119 fact919 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact921 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact121 fact223 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact922 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact319 fact247 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact923 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact133 fact236 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact924 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1689 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1690 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact136 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact925 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1693 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic7 _ _ fact93 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact926 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact927 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1698 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1699 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic65 _ _ _ fact926 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact928 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact120 fact222 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact929 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1704 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1705 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic35 _ _ _ _ _ fact146 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact930 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1708 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic7 _ _ fact149 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact931 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1711 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1712 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact153 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact932 : ¬(TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1715 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1716 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic34 _ _ _ fact273 («conditional_rule.product-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact933 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact161 fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact934 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact935 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1723 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1724 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic34 _ _ _ fact934 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact936 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact926 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact937 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1729 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1730 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact936 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact938 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1733 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1734 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic35 _ _ _ _ _ fact152 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact939 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact936 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact940 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic48 _ _ _ fact161 fact939 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact941 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1741 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  have _h1742 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact940 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact942 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic44 _ _ _ fact279 fact273 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition943 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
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
theorem fact944 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1750 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1751 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic34 _ _ _ fact942 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact945 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact946 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact945 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact947 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact946 fact220 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact948 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1760 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1760
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact949 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1761 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1762 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic66 _ _ _ _ _ _ _ fact948 fact222 fact905 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact950 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact946 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact951 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact950 fact221 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact952 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact953 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact952 fact854 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact954 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic12 _ _ fact953 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))))
theorem fact955 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1774 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1774
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact956 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact955 fact917 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact957 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact952 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact958 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact957 fact919 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact959 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact945 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact960 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact959 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact961 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact960 fact223 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact962 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1789 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1789
  have h1790 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1789
    let h_countable_bounded := h1790
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact963 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact964 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1792 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1793 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact963 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact965 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact966 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1796 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1797 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact965 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact967 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact968 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact969 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1802 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1803 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact968 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact970 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact945 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact971 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact970 fact249 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact972 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact973 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic41 _ _ _ fact972 fact965 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact974 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact975 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1815 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1816 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic65 _ _ _ fact974 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact976 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact959 fact222 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact977 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1821 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1822 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic35 _ _ _ _ _ fact967 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact978 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact962 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact979 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1827 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic7 _ _ fact978 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact980 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact981 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1832 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1833 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact980 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact982 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1836 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1837 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic34 _ _ _ fact273 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact983 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact972 fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact984 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact965 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact985 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1844 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1845 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact984 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact986 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact984 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact987 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1850 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1851 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact986 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact988 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1854 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1855 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic35 _ _ _ _ _ fact973 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact989 : LocallyPathConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact945 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact990 : LocallyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact989 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact991 : SigmaCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact955 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact992 : LindelofSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic12 _ _ fact991 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact993 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic67 _ _ _ _ fact990 fact992 fact978 (fun _ _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-lindelof-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact994 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1868 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition943
  have _h1869 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic32 _ _ _ fact993 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact995 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact996 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact997 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact996 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact998 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic40 _ _ _ fact995 fact997 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition999 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1877 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1877
theorem fact1000 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1876 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1878 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact998 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1001 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact1002 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact1001 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1003 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1883 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1884 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1002 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1004 : Countable (CofiniteTopology ℕ) :=
  have h1890 : Countable ℕ := inferInstance
  let : Countable ℕ := h1890
  (by
    let X := ℕ
    let h_countable := h1890
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact1005 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1892 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1892
  (by
    let X := ℕ
    let h_infinite := h1892
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact1006 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic58 _ _ _ _ fact1004 fact234 fact1005 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact1007 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1894 : Nonempty (CofiniteTopology ℕ) := condition268
  propLogic1 _ _ fact1006 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact1008 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1896 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1897 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic64 _ _ _ _ _ _ _ fact1007 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1009 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1900 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1901 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1001 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1010 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact1011 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1904 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1905 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic68 _ _ _ _ _ fact1010 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1012 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1013 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1014 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1012 fact1013 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1015 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1016 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact217 fact1015 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1017 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact1015 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1018 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact1017 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1019 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact219 fact1018 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1020 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact1021 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1919 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1920 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1020 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1022 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact995 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1023 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact235 fact1022 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1024 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact1020 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1025 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1929 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1930 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1024 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1026 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact1027 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact1026 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1028 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact246 fact1027 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1029 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact1010 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1030 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1939 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1940 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic69 _ _ _ fact1029 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1031 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact218 fact1017 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact1033 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1945 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1946 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1032 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1034 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact1035 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1949 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1950 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic70 _ _ _ _ _ fact1034 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1036 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact245 fact1026 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1037 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1955 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1956 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic32 _ _ _ fact267 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1038 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic12 _ _ fact234 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact1039 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact995 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1040 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact1038 fact1039 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1041 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic12 _ _ fact995 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1042 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact278 fact1041 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1043 : T1Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic3 _ _ _ fact234 fact995 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1044 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact1029 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1045 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1973 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1974 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact1044 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1046 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1977 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1978 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic35 _ _ _ _ _ fact266 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1047 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1981 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h1982 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition999
  propLogic34 _ _ _ fact996 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact1048 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1986 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1986
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact1049 : CompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact1012 fact1048 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1050 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1051 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact1050 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1052 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact1051 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1053 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact219 fact1052 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1054 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1055 : Countable ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact1004 fact1054 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1056 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact1057 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1056 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1058 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic71 _ _ _ _ fact1054 fact1050 fact1057 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1059 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h2003 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h2004 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2003
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h2004
  have h2002 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h2003
    let h_nonempty := h2004
    exact (inferInstance))
  exact h2002
theorem fact1060 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2001 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h2005 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1059
  propLogic34 _ _ _ fact1058 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1061 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h2010 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h2010
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact1062 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic12 _ _ fact1061 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1063 : FirstCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact246 fact1062 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1064 : SecondCountableTopology ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact245 fact1061 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1065 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact1057 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1066 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ _ fact1050 fact1065 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1067 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h2020 : Nonempty (CofiniteTopology ℕ) := condition268
  have _h2021 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1059
  propLogic34 _ _ _ fact1066 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1068 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1069 : T0Space ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic3 _ _ _ fact278 fact1068 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1070 : ¬(BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2027 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h2028 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic72 _ _ _ _ _ _ _ fact755 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1071 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact396 fact304 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1072 : TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic12 _ _ fact1071 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))))
theorem fact1073 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic12 _ _ fact304 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1074 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact397 fact1073 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1075 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2039 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h2040 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic65 _ _ _ fact526 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1076 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact398 fact313 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1077 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact1078 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2045 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h2046 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic34 _ _ _ fact1077 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1079 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2049 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h2050 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact527 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1080 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NatUpperSpace))) :=
  have _h2053 : Nonempty (CofiniteTopology ℝ) := condition371
  have _h2054 : Nonempty TopologyByExample.NatUpperSpace := condition289
  propLogic32 _ _ _ fact529 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1081 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h2061 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2061
  have h2062 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2061
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h2062
  have h2063 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2061
    let h_nontrivial := h2062
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h2063
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2061
    let h_nontrivial := h2062
    let h_nonempty := h2063
    exact (inferInstance))
theorem fact1082 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1081 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1083 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ fact1082 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1084 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact1085 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic12 _ _ fact1084 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact1086 : BaireSpace Bool :=
  propLogic12 _ _ fact1085 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact1087 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1083 fact1086 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1088 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1089 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1090 : TopologyByExample.ScatteredSpace TopologyByExample.NonCoherentAlexandrovSpace := TopologyByExample.ScatteredGaps.alex
theorem fact1091 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1092 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic63 _ _ _ fact1090 fact1091 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1093 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact1092 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1094 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := by
  have h2079 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
  exact h2079
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1095 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := by
  have h2080 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := condition1094
  let : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := h2080
  have h2078 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := inferInstance
  exact h2078
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1096 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h2082 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h2082
theorem fact1097 : BaireSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2081 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1095
  have _h2083 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic74 _ _ _ _ _ _ _ fact1087 fact1089 fact1093 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1098 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact1099 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2086 : Nonempty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := condition1095
  have _h2087 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic75 _ _ _ _ _ fact1098 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1100 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1101 : Finite Bool :=
  have h2094 : Finite Bool := inferInstance
  let : Finite Bool := h2094
  (by
    let X := Bool
    let h_finite := h2094
    exact (inferInstance))
theorem fact1102 : CompactSpace Bool :=
  propLogic12 _ _ fact1101 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact1103 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1100 fact1102 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1104 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1105 : CompactSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1103 fact1104 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1106 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact1107 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1108 : TopologyByExample.DSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1106 fact1107 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1109 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1110 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1109 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1111 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1112 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact1111 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact1113 : FirstCountableTopology Bool :=
  propLogic12 _ _ fact1112 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact1114 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1110 fact1113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1115 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1116 : FirstCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1114 fact1115 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1117 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1109 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1118 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1117 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1119 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact1120 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ _ fact1118 fact1119 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1121 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic2 _ _ fact1101 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact1122 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1120 fact1121 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1123 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1124 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact1123 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1125 : TopologyByExample.ScottTopologySpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic14 _ _ _ fact1124 fact1107 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1126 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1109 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1127 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ fact1126 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1128 : AlexandrovDiscrete Bool :=
  propLogic12 _ _ fact1101 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact1129 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact1128 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact1130 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic12 _ _ fact1129 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact1131 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1127 fact1130 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1132 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic76 _ _ _ _ _ fact1122 fact1125 fact1131 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1133 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h2147 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2147
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2147
    exact (not_countable))
theorem fact1134 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ _ fact1082 fact1133 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1135 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic77 _ _ _ fact1134 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1136 : ¬(SecondCountableTopology ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2150 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic7 _ _ fact1135 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1137 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1119 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1138 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic63 _ _ _ fact1082 fact1137 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1139 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact1140 : T2Space Bool :=
  propLogic2 _ _ fact1139 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact1141 : TopologyByExample.SoberSpace Bool :=
  propLogic12 _ _ fact1140 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact1142 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1138 fact1141 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1143 : TopologyByExample.SoberSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1142 fact1092 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1144 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact1084 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1145 : T0Space Bool :=
  propLogic2 _ _ fact1144 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact1146 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1137 fact1145 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1147 : T0Space ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1146 fact1091 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1148 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact1138 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact1149 : TopologyByExample.KCSpace Bool :=
  propLogic12 _ _ fact1140 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact1150 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic2 _ _ fact1149 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact1151 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic73 _ _ _ fact1148 fact1150 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact1152 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic22 _ _ _ fact1151 fact1093 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1153 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact1154 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact1155 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact1156 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact1154 fact1155 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact1157 : AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact309 fact1156 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1158 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1159 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1156 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1160 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1158 fact1159 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1161 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic12 _ _ fact352 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1162 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact1163 : CompletelyRegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1162 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact1164 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1163 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact1165 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1166 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact1164 fact1165 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1167 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1168 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1167 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact1169 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1168 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact1170 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1169 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1171 : Nonempty (WithDiscreteTopology ℝ) := by
  have h2220 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2220
  have h2221 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2220
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2221
  have h2219 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2220
    let h_infinite := h2221
    exact (inferInstance))
  exact h2219
theorem fact1172 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h2218 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2222 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic66 _ _ _ _ _ _ _ fact1161 fact1166 fact1170 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1173 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1174 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1159 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1175 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1173 fact1174 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1176 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2231 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2232 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic78 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1177 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h2237 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2237
  have h2238 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2237
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h2238
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2237
    let h_infinite := h2238
    exact (Infinite.not_finite))
theorem fact1178 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic51 _ _ _ fact1153 fact1177 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact1179 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2240 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2241 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic34 _ _ _ fact1178 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1180 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1158 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1181 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic22 _ _ _ fact1155 fact1166 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact1182 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1180 fact1181 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1183 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1166 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1184 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact311 fact1183 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1185 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h2255 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h2255
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h2255
    exact (not_countable))
theorem fact1186 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2256 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2257 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic34 _ _ _ fact1185 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1187 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact1188 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1168 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact1189 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1188 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact1190 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1187 fact1189 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1191 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2266 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2267 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic34 _ _ _ fact1177 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1192 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1193 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1167 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1194 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1192 fact1193 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1195 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1196 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2278 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2279 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic65 _ _ _ fact1195 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1197 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact310 fact1166 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1198 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic0 _ _ fact1178 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact1199 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2286 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2287 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic34 _ _ _ fact1198 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1200 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic14 _ _ _ fact1173 fact1187 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1201 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ _ fact1174 fact1189 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact1202 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic79 _ _ _ _ _ fact1200 fact1201 fact1183 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1203 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact1204 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact1203 fact1185 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact1205 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2300 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  propLogic7 _ _ fact1204 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1206 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic63 _ _ _ fact352 fact359 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1207 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1168 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact1208 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1206 fact1207 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1209 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1203 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact1210 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact353 fact1209 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1211 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact1203 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact1212 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact359 fact1211 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1213 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1214 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1215 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1214 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1216 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic80 _ _ _ _ fact318 fact1213 fact1215 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1217 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2321 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2322 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic32 _ _ _ fact1216 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1218 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic0 _ _ fact1195 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1219 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2327 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2328 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic32 _ _ _ fact1218 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1220 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1206 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1221 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact1220 fact1170 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1222 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact1223 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact1222 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1224 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic17 _ _ _ fact1223 fact1215 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1225 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h2339 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2340 : Nonempty (WithDiscreteTopology ℝ) := condition1171
  propLogic32 _ _ _ fact1224 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1226 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := by
  have h2344 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := inferInstance
  exact h2344
theorem fact1227 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2343 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2345 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic18 _ _ _ fact677 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1228 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1158 fact678 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1229 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  have _h2350 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2351 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic74 _ _ _ _ _ _ _ fact1161 fact688 fact700 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1230 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1173 fact679 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1231 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2356 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2357 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic21 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1232 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact303 fact686 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1233 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1180 fact687 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1234 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact311 fact689 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1235 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1187 fact680 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1236 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2368 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  propLogic7 _ _ fact676 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1237 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2371 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2372 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic81 _ _ _ fact694 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1238 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact310 fact688 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1239 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2377 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2378 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic24 _ _ _ fact340 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1240 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic82 _ _ _ _ _ fact1200 fact695 fact689 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1241 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1206 fact681 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1242 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2385 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2386 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic18 _ _ _ fact697 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1243 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact359 fact691 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1244 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2391 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2392 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic18 _ _ _ fact698 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1245 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2395 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2396 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic18 _ _ _ fact699 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1246 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)) :=
  propLogic22 _ _ _ fact1220 fact700 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1247 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  have _h2401 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2402 : Nonempty TopologyByExample.OmegaOneSuccScottSpace := condition1226
  propLogic18 _ _ _ fact701 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact1248 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact1249 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1248 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1250 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact1249 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1251 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact1252 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact1251 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1253 : Nonempty TopologyByExample.SpecRealSpace := by
  have h2412 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h2412
theorem fact1254 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  have _h2411 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2413 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic66 _ _ _ _ _ _ _ fact1161 fact1250 fact1252 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1255 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2416 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2417 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic78 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1256 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1180 fact1249 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1257 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1250 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1258 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact311 fact1257 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1259 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact1260 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ _ fact1259 fact1252 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1261 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1187 fact1260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1262 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact1263 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2430 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  propLogic7 _ _ fact1262 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1264 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2433 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2434 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic65 _ _ _ fact1195 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1265 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact310 fact1250 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1266 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1206 fact1251 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1267 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact1268 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2441 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2442 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic34 _ _ _ fact1267 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1269 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact359 fact1259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1270 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2447 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2448 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic32 _ _ _ fact1216 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1271 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2451 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2452 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic32 _ _ _ fact1218 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1272 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact1220 fact1252 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1273 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.SpecRealSpace))) :=
  have _h2457 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2458 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic32 _ _ _ fact1224 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1274 : CompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1049 fact1104 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1275 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic12 _ _ fact1089 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1276 : TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1053 fact1275 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1277 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact1278 : Countable (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1055 fact1277 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1279 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := by
  have h2470 : Nonempty (CofiniteTopology ℕ) := condition268
  let : Nonempty (CofiniteTopology ℕ) := h2470
  have h2471 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition1059
  let : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := h2471
  have h2469 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := inferInstance
  exact h2469
theorem fact1280 : ¬(TopologyByExample.DSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2472 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1279
  have _h2473 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic32 _ _ _ fact1060 («conditional_rule.product-d-space» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1281 : FirstCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1063 fact1115 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1282 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic14 _ _ _ fact1277 fact1115 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1283 : SecondCountableTopology (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1064 fact1282 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1284 : ¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2482 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1279
  have _h2483 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic32 _ _ _ fact1067 («conditional_rule.product-t-d» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1285 : T0Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact1069 fact1091 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1286 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact1287 : ¬(T1Space (((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2488 : Nonempty ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1))) := condition1279
  have _h2489 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic34 _ _ _ fact1286 («conditional_rule.product-t1» (X := ((CofiniteTopology ℕ) × (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1288 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact1289 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  have _h2492 : Nonempty TopologyByExample.Telophase := condition95
  have _h2493 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic74 _ _ _ _ _ _ _ fact1288 fact1250 fact1252 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1290 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2496 : Nonempty TopologyByExample.Telophase := condition95
  have _h2497 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic21 _ _ _ _ _ fact106 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1291 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact1292 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2500 : Nonempty TopologyByExample.Telophase := condition95
  have _h2501 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic18 _ _ _ fact1291 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1293 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact131 fact1260 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1294 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact1295 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic29 _ _ _ fact1248 fact1294 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1296 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2508 : Nonempty TopologyByExample.Telophase := condition95
  have _h2509 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic81 _ _ _ fact1295 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1297 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact1298 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1297 fact1251 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1299 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2514 : Nonempty TopologyByExample.Telophase := condition95
  have _h2515 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic18 _ _ _ fact1267 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1300 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact160 fact1259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1301 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact1267 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1302 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2522 : Nonempty TopologyByExample.Telophase := condition95
  have _h2523 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic18 _ _ _ fact1301 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1303 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact1301 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1304 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace))) :=
  have _h2528 : Nonempty TopologyByExample.Telophase := condition95
  have _h2529 : Nonempty TopologyByExample.SpecRealSpace := condition1253
  propLogic18 _ _ _ fact1303 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact1305 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact1297 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact1306 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.SpecRealSpace)) :=
  propLogic22 _ _ _ fact1305 fact1252 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1307 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2536 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2536
theorem fact1308 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2537 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2538 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact94 («conditional_rule.product-alexandrov» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1309 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2541 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2542 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact100 («conditional_rule.product-b-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1310 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2545 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2546 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic83 _ _ _ _ _ _ _ fact912 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1311 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2549 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2550 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact99 («conditional_rule.product-c-space» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1312 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact1313 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2553 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2554 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic21 _ _ _ _ _ fact1312 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1314 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact1315 : CompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1314 fact111 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1316 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1317 : PrespectralSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1316 fact119 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1318 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic2 _ _ fact1316 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1319 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1318 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1320 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1319 fact121 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1321 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1322 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1323 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic22 _ _ _ fact1321 fact1322 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1324 : Countable ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1323 fact319 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1325 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1326 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1327 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1326 fact133 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1328 : ¬(Finite ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2575 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2576 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact136 («conditional_rule.product-finite» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1329 : ¬(FirstCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2579 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  propLogic7 _ _ fact93 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1330 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2582 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2583 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic81 _ _ _ fact926 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1331 : LocallyCompactSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1318 fact120 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1332 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact1312 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1333 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2590 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2591 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact1332 («conditional_rule.product-noetherian» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1334 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2594 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2595 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact146 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1335 : ¬(SecondCountableTopology ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2598 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  propLogic7 _ _ fact149 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1336 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2601 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2602 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact153 («conditional_rule.product-sober» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1337 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1338 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1337 fact157 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1339 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1325 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1340 : T0Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1339 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1341 : T1Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact1325 fact132 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1342 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2615 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2616 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact936 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1343 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2619 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2620 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact152 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1344 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2623 : Nonempty TopologyByExample.TwoLimitSequence := condition1307
  have _h2624 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact940 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1345 : AlexandrovDiscrete TopologyByExample.Pseudocircle := inferInstance
theorem fact1346 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.Pseudocircle) := TopologyByExample.Pseudocircle.not_biconnected
theorem fact1347 : PreconnectedSpace TopologyByExample.Pseudocircle := TopologyByExample.Pseudocircle.preconnectedSpace
theorem fact1348 : LocallyCompactSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact1345 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1349 : TopologyByExample.CoreCompactSpace TopologyByExample.Pseudocircle :=
  propLogic12 _ _ fact1348 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Pseudocircle)))
theorem fact1350 : Finite TopologyByExample.Pseudocircle := inferInstance
theorem fact1351 : Countable TopologyByExample.Pseudocircle :=
  propLogic12 _ _ fact1350 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Pseudocircle)))
theorem fact1352 : T0Space TopologyByExample.Pseudocircle := inferInstance
theorem fact1353 : TopologyByExample.SoberSpace TopologyByExample.Pseudocircle :=
  propLogic63 _ _ _ fact1350 fact1352 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (TopologyByExample.Pseudocircle)))
theorem fact1354 : TopologyByExample.WellFilteredSpace TopologyByExample.Pseudocircle :=
  propLogic2 _ _ fact1353 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1355 : TopologyByExample.DSpace TopologyByExample.Pseudocircle :=
  propLogic3 _ _ _ fact1352 fact1354 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.Pseudocircle)))
theorem fact1356 : TopologyByExample.ScatteredSpace TopologyByExample.Pseudocircle :=
  propLogic63 _ _ _ fact1350 fact1352 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.Pseudocircle)))
theorem fact1357 : ¬(Subsingleton TopologyByExample.Pseudocircle) :=
  propLogic0 _ _ fact1346 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1358 : TopologyByExample.TDSpace TopologyByExample.Pseudocircle :=
  propLogic36 _ _ _ fact1352 fact1345 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.Pseudocircle)))
theorem fact1359 : ¬(TotallyDisconnectedSpace TopologyByExample.Pseudocircle) :=
  propLogic17 _ _ _ fact1347 fact1357 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.Pseudocircle)))
theorem fact1360 : ¬(T1Space TopologyByExample.Pseudocircle) :=
  propLogic25 _ _ _ fact1356 fact1359 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.Pseudocircle)))
theorem fact1361 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact1362 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact1363 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1364 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic84 _ _ _ _ fact1361 fact1362 fact1363 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1365 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1366 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1365 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1367 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1368 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1369 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1370 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1371 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic2 _ _ fact1368 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1372 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic12 _ _ fact1371 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1373 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact1374 : ¬(Finite TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact1370 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1375 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic12 _ _ fact1362 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1376 : PreirreducibleSpace TopologyByExample.RealScottSpace := TopologyByExample.RealScottSpace.preirreducibleSpace
theorem fact1377 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic41 _ _ _ fact1361 fact1373 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1378 : ¬(TopologyByExample.KCSpace TopologyByExample.RealScottSpace) :=
  propLogic1 _ _ fact1377 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact1379 : LocallyConnectedSpace TopologyByExample.RealScottSpace :=
  propLogic2 _ _ fact1376 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.RealScottSpace)))
theorem fact1380 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact1370 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1381 : ¬(ParacompactSpace TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ _ fact1376 fact1370 (fun _ _ ↦ «conditional_rule.paracompact-hyperconnected-implies-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1382 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1383 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ _ fact1376 fact1367 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.RealScottSpace)))
theorem fact1384 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1385 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact1373 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact1386 : ¬(T2Space TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact1385 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealScottSpace)))
theorem fact1387 : ¬(ZeroDimensionalSpace TopologyByExample.RealScottSpace) :=
  propLogic17 _ _ _ fact1379 fact1381 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-paracompact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1388 : Finite Prop := inferInstance
theorem fact1389 : AlexandrovDiscrete Prop :=
  propLogic12 _ _ fact1388 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Prop)))
theorem fact1390 : CompactSpace Prop :=
  propLogic12 _ _ fact1388 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact1391 : LocallyCompactSpace Prop :=
  propLogic2 _ _ fact1389 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Prop)))
theorem fact1392 : TopologyByExample.CoreCompactSpace Prop :=
  propLogic12 _ _ fact1391 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Prop)))
theorem fact1393 : Countable Prop :=
  propLogic12 _ _ fact1388 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Prop)))
theorem fact1394 : T0Space Prop := inferInstance
theorem fact1395 : TopologyByExample.SoberSpace Prop :=
  propLogic63 _ _ _ fact1388 fact1394 (fun _ _ ↦ «conditional_rule.finite-t0-implies-sober» (X := (Prop)))
theorem fact1396 : TopologyByExample.WellFilteredSpace Prop :=
  propLogic2 _ _ fact1395 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Prop)))
theorem fact1397 : TopologyByExample.DSpace Prop :=
  propLogic3 _ _ _ fact1394 fact1396 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Prop)))
theorem fact1398 : SecondCountableTopology Prop :=
  propLogic2 _ _ fact1388 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact1399 : FirstCountableTopology Prop :=
  propLogic12 _ _ fact1398 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Prop)))
theorem fact1400 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact1401 : ¬(TopologyByExample.UniqueSequentialLimitsSpace Prop) :=
  propLogic0 _ _ fact1400 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (Prop)))
theorem fact1402 : ¬(TopologyByExample.KCSpace Prop) :=
  propLogic1 _ _ fact1401 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Prop)))
theorem fact1403 : TopologyByExample.ScatteredSpace Prop :=
  propLogic63 _ _ _ fact1388 fact1394 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact1404 : TopologyByExample.TDSpace Prop :=
  propLogic2 _ _ fact1403 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (Prop)))
theorem fact1405 : ¬(T2Space Prop) :=
  propLogic0 _ _ fact1400 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact1406 : ¬(TotallySeparatedSpace Prop) :=
  propLogic0 _ _ fact1405 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact1407 : ¬(ZeroDimensionalSpace Prop) :=
  propLogic48 _ _ _ fact1394 fact1406 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (Prop)))
theorem fact1408 : ¬(BaireSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_baireSpace
theorem fact1409 : TopologyByExample.UltraconnectedSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic9 _ («conditional_rule.smyth-powerdomain-ultraconnected» (X := (ℚ)))
theorem fact1410 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic12 _ _ fact1409 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1411 : ¬(IndiscreteTopology (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1412 : ¬(CompletelyRegularSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic44 _ _ _ fact1410 fact1411 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1413 : ¬(R0Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic29 _ _ _ fact1409 fact1411 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1414 : ¬(T1Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact1413 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1415 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact1414 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1416 : ¬(TopologyByExample.KCSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic1 _ _ fact1415 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1417 : ¬(T2Space (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact1414 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1418 : ¬(ZeroDimensionalSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic0 _ _ fact1412 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1419 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1262 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1420 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact1421 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact1420 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1422 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact1423 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1248 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1424 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic12 _ _ fact1248 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1425 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic56 _ _ _ _ fact1259 fact1248 fact1291 (fun _ _ _ ↦ «conditional_rule.t0-countable-dimensional-noetherian-implies-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact1427 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact1262 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1428 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact1425 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.SpecRealSpace)))
theorem fact1429 : BaireSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic9 _ («conditional_rule.alexandroff-duplicate-baire» (X := (CofiniteTopology ℕ)))
theorem fact1430 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact1431 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1430 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact1432 : BaireSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1431 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.MetricFan)))
theorem fact1433 : BaireSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1429 fact1432 («conditional_rule.sum-baire» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1434 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h2758 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2758
  (by
    let X := ℕ
    let h_infinite := h2758
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact1435 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic17 _ _ _ fact246 fact1434 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact1436 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic85 _ _ _ fact234 fact1435 («conditional_rule.alexandroff-duplicate-coherent-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact1437 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact1436 («conditional_rule.sum-coherent» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1438 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact1439 : T2Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact1440 : TopologyByExample.SoberSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1439 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.MetricFan)))
theorem fact1441 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact1442 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan) :=
  propLogic44 _ _ _ fact1440 fact1441 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.MetricFan)))
theorem fact1443 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic34 _ _ _ fact1442 («conditional_rule.sum-core-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1444 : T1Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic23 _ _ fact234 («conditional_rule.alexandroff-duplicate-t1» (X := (CofiniteTopology ℕ)))
theorem fact1445 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact1444 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact1446 : T1Space TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1439 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact1447 : TopologyByExample.DSpace TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1446 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.MetricFan)))
theorem fact1448 : TopologyByExample.DSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1445 fact1447 («conditional_rule.sum-d-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1449 : FirstCountableTopology (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic86 _ _ _ fact234 fact246 («conditional_rule.alexandroff-duplicate-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact1450 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic12 _ _ fact1438 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact1451 : FirstCountableTopology ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1449 fact1450 («conditional_rule.sum-first-countable» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1452 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1453 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1452 («conditional_rule.alexandroff-duplicate-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact1454 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact1453 («conditional_rule.sum-kc-space» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1455 : ¬(LocallyCompactSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic34 _ _ _ fact1441 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1456 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact267 («conditional_rule.alexandroff-duplicate-reflects-sober» (X := (CofiniteTopology ℕ)))
theorem fact1457 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact1456 («conditional_rule.sum-sober» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1458 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic12 _ _ fact1444 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))))
theorem fact1459 : TopologyByExample.TDSpace TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1431 (fun _ ↦ «conditional_rule.scattered-implies-t-d» (X := (TopologyByExample.MetricFan)))
theorem fact1460 : TopologyByExample.TDSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1458 fact1459 («conditional_rule.sum-t-d» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1461 : T0Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) :=
  propLogic23 _ _ fact278 («conditional_rule.alexandroff-duplicate-t0» (X := (CofiniteTopology ℕ)))
theorem fact1462 : T0Space TopologyByExample.MetricFan :=
  propLogic2 _ _ fact1431 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.MetricFan)))
theorem fact1463 : T0Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1461 fact1462 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1464 : T1Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan)) :=
  propLogic60 _ _ _ fact1444 fact1446 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1465 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact1434 («conditional_rule.alexandroff-duplicate-t2» (X := (CofiniteTopology ℕ)))
theorem fact1466 : ¬(T2Space ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact1465 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1467 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) :=
  propLogic20 _ _ fact266 («conditional_rule.alexandroff-duplicate-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact1468 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ)) ⊕ (TopologyByExample.MetricFan))) :=
  propLogic32 _ _ _ fact1467 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.AlexandroffDuplicate (CofiniteTopology ℕ))) (Y := (TopologyByExample.MetricFan)))
theorem fact1469 : BaireSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1470 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic9 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1471 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic12 _ _ fact1322 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1472 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic60 _ _ _ fact1470 fact1471 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1473 : BaireSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic61 _ _ _ fact1469 fact1472 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1474 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact303 fact917 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1475 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1474 fact306 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1476 : CompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact1475 («conditional_rule.closed-extension-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1477 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ fact1048 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1478 : CompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic60 _ _ _ fact1477 fact1314 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1479 : CompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic61 _ _ _ fact1476 fact1478 («conditional_rule.sum-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1480 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact311 fact223 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1481 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1480 fact315 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1482 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact1481 («conditional_rule.closed-extension-core-compact» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1483 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ fact1052 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1484 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic60 _ _ _ fact1483 fact1319 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1485 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic61 _ _ _ fact1482 fact1484 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1486 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact318 fact247 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1487 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1486 fact321 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1488 : Countable (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact1487 («conditional_rule.closed-extension-countable» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1489 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ fact1054 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1490 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic60 _ _ _ fact1489 fact1323 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1491 : Countable ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic61 _ _ _ fact1488 fact1490 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1492 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact325 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1493 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact1492 («conditional_rule.closed-extension-d-space» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1494 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic24 _ _ _ fact1493 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1495 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2876 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h2877 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  propLogic18 _ _ _ fact273 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1496 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1495 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1497 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic20 _ _ fact1496 («conditional_rule.closed-extension-t-d» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1498 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic24 _ _ _ fact1497 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1499 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic22 _ _ _ fact359 fact279 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1500 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1499 fact360 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1501 : T0Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic23 _ _ fact1500 («conditional_rule.closed-extension-t0» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1502 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic23 _ _ fact1068 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1503 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic60 _ _ _ fact1502 fact1339 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1504 : T0Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic61 _ _ _ fact1501 fact1503 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1505 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := by
  have h2898 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  let : Nonempty TopologyByExample.PosetTwoZeros := h2898
  have h2899 : Nonempty TopologyByExample.NatTopScottSpace := condition269
  let : Nonempty TopologyByExample.NatTopScottSpace := h2899
  have h2897 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2897
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1506 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := by
  have h2900 : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := condition1505
  let : Nonempty ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) := h2900
  have h2896 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := inferInstance
  exact h2896
theorem fact1507 : ¬(T1Space (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  have _h2901 : Nonempty (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) := condition1506
  propLogic8 _ («conditional_rule.closed-extension-not-t1» (X := (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1508 : ¬(T1Space ((TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic24 _ _ _ fact1507 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1509 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1153 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact1510 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic12 _ _ fact1509 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact1511 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact1512 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1510 fact1511 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1513 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1178 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1514 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact1515 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1516 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1515 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1517 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1183 fact1516 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1518 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1185 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1519 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact1520 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1519 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1521 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1177 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1522 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact1523 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact1524 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic29 _ _ _ fact1522 fact1523 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1525 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1524 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1526 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1166 fact1515 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1527 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1198 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1528 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact1529 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1201 fact1528 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1530 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact1204 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1531 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact1532 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic41 _ _ _ fact1531 fact1519 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1533 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact1532 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1534 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1533 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1535 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1211 fact1531 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1536 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact1537 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1536 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1538 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1536 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1539 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1538 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1540 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1532 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1541 : TopologyByExample.UltraconnectedSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.ultraconnectedSpace
theorem fact1542 : TopologyByExample.StronglyConnectedSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1541 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1543 : ¬(PreirreducibleSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_preirreducibleSpace
theorem fact1544 : ¬(IndiscreteTopology TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1543 (fun _ ↦ «conditional_rule.indiscrete-implies-hyperconnected» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1545 : ¬(CompletelyRegularSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic44 _ _ _ fact1542 fact1544 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1546 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact1545 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1547 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1546 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1548 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1549 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1550 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact1551 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic84 _ _ _ _ fact1548 fact1549 fact1550 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1552 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic34 _ _ _ fact1551 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1553 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1554 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact809 fact1553 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1555 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact1553 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1556 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact810 fact1555 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1557 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact1558 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact762 fact1557 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1559 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact789 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1560 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact809 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1561 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact1553 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1562 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact1560 fact1561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1563 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact1555 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1564 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic12 _ _ fact1563 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1565 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact772 fact1564 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1566 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic34 _ _ _ fact1550 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1567 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact790 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1568 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic12 _ _ fact1549 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact1569 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact793 fact1568 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1570 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1571 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1572 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact1571 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1573 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact1570 fact1572 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1574 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic87 _ _ _ fact1560 fact1573 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1575 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1574 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1576 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact771 fact1563 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1577 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact806 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1578 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact818 fact1549 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1579 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact1580 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic34 _ _ _ fact1579 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1581 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic60 _ _ _ fact832 fact1548 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1582 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1583 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact1582 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1584 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic17 _ _ _ fact1570 fact1583 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1585 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact831 fact1584 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1586 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1585 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1587 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1588 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic14 _ _ _ fact1570 fact779 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1589 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic37 _ _ _ fact1588 fact1571 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1590 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact1587 fact1589 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1591 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1590 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1592 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic32 _ _ _ fact1573 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact1593 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic12 _ _ fact831 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1594 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1595 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1596 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic14 _ _ _ fact1594 fact1595 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1597 : PreirreducibleSpace TopologyByExample.UnitIntervalScottSpace := TopologyByExample.UnitIntervalScottSpace.preirreducibleSpace
theorem fact1598 : BaireSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic22 _ _ _ fact1596 fact1597 (fun _ _ ↦ «conditional_rule.sober-hyperconnected-implies-baire» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1599 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact1593 fact1598 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1600 : TopologyByExample.CoherentSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1601 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact762 fact1600 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1602 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1603 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic12 _ _ fact1602 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1604 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact793 fact1603 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1605 : TopologyByExample.ScottTopologySpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic14 _ _ _ fact1594 fact1595 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1606 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact812 fact1605 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1607 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact818 fact1602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1608 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1609 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic60 _ _ _ fact832 fact1608 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1610 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic34 _ _ _ fact874 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact1611 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact942 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1612 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact312 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1613 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact220 fact1612 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1614 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1615 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact1612 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1616 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact221 fact1615 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1617 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact855 fact763 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1618 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact917 fact305 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1619 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact919 fact1073 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1620 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact223 fact314 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1621 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact247 fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1622 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1623 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact249 fact794 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1624 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact1625 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic29 _ _ _ fact854 fact1624 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1626 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1625 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1627 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact222 fact313 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1628 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic14 _ _ _ fact221 fact236 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1629 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact1628 fact813 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1630 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact248 fact819 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1631 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1632 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact273 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1633 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic60 _ _ _ fact279 fact354 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1634 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact934 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1635 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic0 _ _ fact934 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1636 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1635 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1637 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact838 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1638 : PreirreducibleSpace TopologyByExample.NatTopScottSpace := TopologyByExample.NatTopScottSpace.preirreducibleSpace
theorem fact1639 : LocallyConnectedSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact1638 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1640 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic41 _ _ _ fact1639 fact942 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1641 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact1640 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1642 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact942 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1643 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact293 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1644 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1643 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1645 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact297 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1646 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1645 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1647 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3129 : Nonempty TopologyByExample.KhalimskyLine := condition800
  have _h3130 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic68 _ _ _ _ _ fact1098 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1648 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1647 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1649 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1648 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1650 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3137 : Nonempty TopologyByExample.KhalimskyLine := condition800
  have _h3138 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic32 _ _ _ fact789 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1651 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1650 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1652 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1651 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1653 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact772 fact1275 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1654 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1653 fact315 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1655 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact223 fact1654 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1656 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact779 fact1277 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1657 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1656 fact321 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1658 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact247 fact1657 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1659 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact325 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1660 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1659 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1661 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact1624 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1662 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact331 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1663 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1662 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1664 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact771 fact1089 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1665 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1664 fact337 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1666 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact222 fact1665 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1667 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h3173 : Nonempty TopologyByExample.KhalimskyLine := condition800
  have _h3174 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition1096
  propLogic32 _ _ _ fact806 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1668 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact1667 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1669 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1668 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1670 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact343 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1671 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1670 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1672 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact346 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1673 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1674 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact349 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1675 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1674 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1676 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic28 _ _ _ fact273 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1677 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact832 fact1091 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1678 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic61 _ _ _ fact1677 fact360 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1679 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact279 fact1678 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1680 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic18 _ _ _ fact365 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1681 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ _ fact1680 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1682 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1227 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1683 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1612 fact1228 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1684 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1685 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1615 fact1230 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1686 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1231 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1687 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact1073 fact1233 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1688 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact314 fact1234 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1689 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1690 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1236 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1691 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1692 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic29 _ _ _ fact304 fact1691 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1693 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1692 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1694 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact313 fact1238 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1695 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact813 fact1240 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1696 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact824 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1697 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic18 _ _ _ fact1242 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1698 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))) :=
  propLogic61 _ _ _ fact354 fact1243 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1699 : ¬(T1Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1077 («conditional_rule.sum-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1700 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact1077 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1701 : ¬(T2Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1700 («conditional_rule.sum-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1702 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact838 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1703 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact1700 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1704 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic48 _ _ _ fact354 fact1703 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1705 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace)))) :=
  propLogic24 _ _ _ fact1704 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.OmegaOneSuccScottSpace))))
theorem fact1706 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic24 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1707 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic28 _ _ _ fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1708 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1707 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1709 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1647 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1710 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1709 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1711 : ¬(CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic33 _ _ _ fact1650 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1712 : ¬(CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))) :=
  propLogic18 _ _ _ fact1711 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1713 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact775 fact1653 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1714 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact314 fact1713 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1715 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact780 fact1656 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1716 : Countable ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact320 fact1715 («conditional_rule.sum-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1717 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact793 fact1115 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1718 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact796 fact1717 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1719 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact794 fact1718 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1720 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact774 fact1664 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1721 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact313 fact1720 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1722 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic88 _ _ _ _ _ fact812 fact1125 fact772 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1723 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact814 fact1722 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1724 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact813 fact1723 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1725 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact818 fact1282 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1726 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact795 fact1725 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1727 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact819 fact1726 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1728 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic30 _ _ _ fact744 fact1677 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1729 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic61 _ _ _ fact354 fact1728 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)))))
theorem fact1730 : ¬(BaireSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic34 _ _ _ fact1408 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1731 : TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic60 _ _ _ fact685 fact37 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1732 : ¬(CompactSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic34 _ _ _ fact59 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1733 : ¬(Countable ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic32 _ _ _ fact690 («conditional_rule.sum-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1734 : TopologyByExample.DSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic60 _ _ _ fact680 fact56 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1735 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic60 _ _ _ fact695 fact74 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1736 : T0Space ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic60 _ _ _ fact691 fact52 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1737 : TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneSuccScottSpace) ⊕ (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic60 _ _ _ fact700 fact55 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)) (Y := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact1738 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1739 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1192 fact796 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1740 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1200 fact814 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1741 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic14 _ _ _ fact318 fact1192 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1742 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact1741 fact795 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1743 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic60 _ _ _ fact359 fact744 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1744 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic33 _ _ _ fact1738 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1745 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic28 _ _ _ fact1373 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1746 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1375 fact1739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1747 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1382 fact1740 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1748 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1362 fact1742 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1749 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic28 _ _ _ fact1383 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1750 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic30 _ _ _ fact1361 fact1743 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1751 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic28 _ _ _ fact1377 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact1752 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic28 _ _ _ fact1370 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1753 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instNoetherianSpace
theorem fact1754 : PrespectralSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ fact1753 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1755 : LocallyCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic2 _ _ fact1754 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1756 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoOmegaOneTopScottSpace :=
  propLogic12 _ _ fact1755 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1757 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic60 _ _ _ fact311 fact1756 («conditional_rule.sum-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1758 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic30 _ _ _ fact1372 fact1757 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1759 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic28 _ _ _ fact1373 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1760 : ¬(FirstCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) := TopologyByExample.TwoOmegaOneTopScottSpace.not_firstCountableTopology
theorem fact1761 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic34 _ _ _ fact1760 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1762 : ¬(FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic33 _ _ _ fact1761 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1763 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instScottTopologySpace
theorem fact1764 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic60 _ _ _ fact1200 fact1763 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1765 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic30 _ _ _ fact1382 fact1764 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1766 : ¬(SecondCountableTopology TopologyByExample.TwoOmegaOneTopScottSpace) :=
  propLogic0 _ _ fact1760 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1767 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic34 _ _ _ fact1766 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1768 : ¬(SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)))) :=
  propLogic33 _ _ _ fact1767 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1769 : T0Space TopologyByExample.TwoOmegaOneTopScottSpace := TopologyByExample.TwoOmegaOneTopScottSpace.instT0Space
theorem fact1770 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace)) :=
  propLogic60 _ _ _ fact359 fact1769 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoOmegaOneTopScottSpace)))
theorem fact1771 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))) :=
  propLogic30 _ _ _ fact1361 fact1770 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoOmegaOneTopScottSpace))))
theorem fact1772 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3374 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3375 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact94 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1773 : ¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1772 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1774 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3380 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3381 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact100 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1775 : ¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1774 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1776 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3386 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3387 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact99 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1777 : ¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1776 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1778 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3392 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3393 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic21 _ _ _ _ _ fact204 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1779 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1778 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1780 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3398 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3399 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact209 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1781 : ¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1780 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1782 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3404 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3405 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact191 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1783 : ¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1782 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1784 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact215 fact121 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1785 : TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic30 _ _ _ fact1257 fact1784 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1786 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3414 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3415 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact230 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1787 : ¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1786 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1788 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact233 fact133 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1789 : TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic30 _ _ _ fact1260 fact1788 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1790 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3424 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3425 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact136 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1791 : ¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1790 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1792 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3430 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  propLogic7 _ _ fact93 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1793 : ¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1792 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1794 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3435 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3436 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic24 _ _ _ fact256 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1795 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1794 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1796 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3441 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3442 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact146 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1797 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1796 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1798 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3447 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  propLogic7 _ _ fact149 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1799 : ¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1798 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1800 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3452 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3453 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic18 _ _ _ fact153 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1801 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1800 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1802 : ¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic28 _ _ _ fact1267 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1803 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic22 _ _ _ fact277 fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1804 : T0Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic30 _ _ _ fact1259 fact1803 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1805 : ¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic28 _ _ _ fact1301 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1806 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h3466 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition253
  have _h3467 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition96
  propLogic26 _ _ _ _ _ fact152 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1807 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ _ fact1806 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1808 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1809 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic61 _ _ _ fact1510 fact1808 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1810 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1594 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1811 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1596 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1812 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h3480 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h3480
theorem fact1813 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h3479 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h3481 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1812
  propLogic66 _ _ _ _ _ _ _ fact1161 fact1810 fact1811 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1814 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1511 fact1813 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1815 : BaireSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1809 fact1814 («conditional_rule.sum-baire» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1816 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h3488 : Nonempty TopologyByExample.PosetTwoZeros := condition334
  have _h3489 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1812
  propLogic78 _ _ _ _ _ fact300 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1817 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic18 _ _ _ fact1816 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1818 : ¬(TopologyByExample.CoherentSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic18 _ _ _ fact1817 («conditional_rule.sum-coherent» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1819 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1519 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1820 : ¬(TopologyByExample.DSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic18 _ _ _ fact1819 («conditional_rule.sum-d-space» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1821 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic61 _ _ _ fact1193 fact796 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1822 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact1514 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1823 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact1192 fact1603 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1824 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1822 fact1823 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1825 : FirstCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1821 fact1824 («conditional_rule.sum-first-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1826 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic61 _ _ _ fact1201 fact814 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1827 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic88 _ _ _ _ _ fact1200 fact1605 fact311 («conditional_rule.product-scott-core-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1828 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1528 fact1827 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1829 : TopologyByExample.ScottTopologySpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1826 fact1828 («conditional_rule.sum-scott» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1830 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic24 _ _ _ fact1204 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1831 : ¬(SecondCountableTopology (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic24 _ _ _ fact1830 («conditional_rule.sum-second-countable» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1832 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1533 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1833 : ¬(TopologyByExample.SoberSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic18 _ _ _ fact1832 («conditional_rule.sum-sober» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1834 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic61 _ _ _ fact1211 fact744 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1835 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic3 _ _ _ fact359 fact1608 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1836 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic61 _ _ _ fact1531 fact1835 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1837 : T0Space (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic61 _ _ _ fact1834 fact1836 («conditional_rule.sum-t0» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1838 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic24 _ _ _ fact1532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1839 : ¬(TopologyByExample.WellFilteredSpace (((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic18 _ _ _ fact1838 («conditional_rule.sum-well-filtered» (X := ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1840 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact1841 : CountablyCompactSpace Circle :=
  propLogic2 _ _ fact1840 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact1842 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1843 : RegularSpace Circle :=
  propLogic2 _ _ fact1842 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact1844 : BaireSpace Circle :=
  propLogic3 _ _ _ fact1841 fact1843 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact1845 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact1846 : LocallyCompactSpace Circle :=
  propLogic31 _ _ _ fact1845 fact1840 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact1847 : T2Space Circle :=
  propLogic2 _ _ fact1842 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact1848 : TopologyByExample.KCSpace Circle :=
  propLogic12 _ _ fact1847 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact1849 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic2 _ _ fact1848 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1850 : Nonempty Circle := by
  have h3551 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h3551
theorem fact1851 : BaireSpace (Circle × Circle) :=
  have _h3552 : Nonempty Circle := condition1850
  have _h3553 : Nonempty Circle := condition1850
  propLogic89 _ _ _ _ _ fact1844 fact1846 fact1849 («conditional_rule.product-baire-transfers» (X := (Circle)) (Y := (Circle)))
theorem fact1852 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact1853 : BaireSpace TopologyByExample.ArensFort :=
  propLogic12 _ _ fact1852 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1854 : BaireSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic10 _ _ fact1853 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.ArensFort)))
theorem fact1855 : BaireSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1851 fact1854 («conditional_rule.sum-baire» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1856 : T2Space (Circle × Circle) :=
  propLogic90 _ _ fact1847 fact1847 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1857 : TopologyByExample.KCSpace (Circle × Circle) :=
  propLogic12 _ _ fact1856 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle × Circle)))
theorem fact1858 : TopologyByExample.CoherentSpace (Circle × Circle) :=
  propLogic12 _ _ fact1857 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Circle × Circle)))
theorem fact1859 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1860 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic91 _ _ _ _ _ _ _ _ _ _ fact1859 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1861 : TopologyByExample.CoherentSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1858 fact1860 («conditional_rule.sum-coherent» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1862 : CompactSpace (Circle × Circle) :=
  propLogic90 _ _ fact1840 fact1840 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1863 : CompactSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic9 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.ArensFort)))
theorem fact1864 : CompactSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1862 fact1863 («conditional_rule.sum-compact» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1865 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact1866 : ¬(DiscreteTopology Circle) :=
  propLogic1 _ _ fact1865 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact1867 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact1868 : ¬(Countable Circle) :=
  propLogic92 _ _ _ fact1866 fact1867 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact1869 : ¬(Countable (Circle × Circle)) :=
  have _h3582 : Nonempty Circle := condition1850
  have _h3583 : Nonempty Circle := condition1850
  propLogic93 _ _ fact1868 («conditional_rule.product-countable» (X := (Circle)) (Y := (Circle)))
theorem fact1870 : ¬(Countable ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic32 _ _ _ fact1869 («conditional_rule.sum-countable» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1871 : T1Space Circle :=
  propLogic12 _ _ fact1847 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact1872 : TopologyByExample.DSpace Circle :=
  propLogic12 _ _ fact1871 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact1873 : TopologyByExample.DSpace (Circle × Circle) :=
  propLogic90 _ _ fact1872 fact1872 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1874 : T1Space TopologyByExample.ArensFort :=
  propLogic12 _ _ fact1859 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1875 : T1Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ fact1874 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.ArensFort)))
theorem fact1876 : TopologyByExample.DSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic12 _ _ fact1875 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1877 : TopologyByExample.DSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1873 fact1876 («conditional_rule.sum-d-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1878 : ¬(TopologyByExample.KCSpace (OnePoint TopologyByExample.ArensFort)) := TopologyByExample.DomainTheorySeedValues.opcArensFort_not_kcSpace
theorem fact1879 : ¬(TopologyByExample.KCSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort))) :=
  propLogic34 _ _ _ fact1878 («conditional_rule.sum-kc-space» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1880 : TopologyByExample.TDSpace Circle :=
  propLogic12 _ _ fact1871 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact1881 : TopologyByExample.TDSpace (Circle × Circle) :=
  propLogic90 _ _ fact1880 fact1880 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1882 : TopologyByExample.TDSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic12 _ _ fact1875 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (OnePoint TopologyByExample.ArensFort)))
theorem fact1883 : TopologyByExample.TDSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1881 fact1882 («conditional_rule.sum-t-d» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1884 : TopologicalSpace.SeparableSpace Circle :=
  propLogic31 _ _ _ fact1845 fact1840 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact1885 : T0Space Circle :=
  propLogic31 _ _ _ fact1884 fact1867 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact1886 : T0Space (Circle × Circle) :=
  propLogic90 _ _ fact1885 fact1885 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1887 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact1852 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1888 : T0Space (OnePoint TopologyByExample.ArensFort) :=
  propLogic11 _ _ fact1887 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.ArensFort)))
theorem fact1889 : T0Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1886 fact1888 («conditional_rule.sum-t0» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1890 : T1Space (Circle × Circle) :=
  propLogic90 _ _ fact1871 fact1871 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (Circle)))
theorem fact1891 : T1Space ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1890 fact1875 («conditional_rule.sum-t1» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1892 : TopologyByExample.WellFilteredSpace (Circle × Circle) :=
  propLogic90 _ _ fact1849 fact1849 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (Circle)) (Y := (Circle)))
theorem fact1893 : TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.ArensFort) :=
  propLogic94 _ _ _ _ _ _ _ _ _ _ fact1859 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.ArensFort)))
theorem fact1894 : TopologyByExample.WellFilteredSpace ((Circle × Circle) ⊕ (OnePoint TopologyByExample.ArensFort)) :=
  propLogic60 _ _ _ fact1892 fact1893 («conditional_rule.sum-well-filtered» (X := (Circle × Circle)) (Y := (OnePoint TopologyByExample.ArensFort)))
theorem fact1895 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact746 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1896 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact751 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1897 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1808 fact1511 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1898 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact750 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1899 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1522 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1900 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact765 fact1899 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1901 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic12 _ _ fact764 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1902 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1522 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1903 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact1901 fact1902 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1904 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic12 _ _ fact1522 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1905 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact773 fact1904 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1906 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact775 fact1516 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1907 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact1908 : Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact780 fact1907 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1909 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1519 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1910 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1523 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1911 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact796 fact1822 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1912 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1524 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1913 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact774 fact1515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1914 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact814 fact1528 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1915 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic14 _ _ _ fact1907 fact1822 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1916 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact795 fact1915 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1917 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1533 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1918 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact745 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1919 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic61 _ _ _ fact744 fact1531 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1920 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1536 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1921 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1538 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1922 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1532 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1923 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic18 _ _ _ fact1546 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact1924 : BaireSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1598 fact1897 («conditional_rule.sum-baire» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1925 : TopologyByExample.CoherentSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1600 fact1900 («conditional_rule.sum-coherent» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1926 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1927 : CompactSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1926 fact1903 («conditional_rule.sum-compact» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1928 : ¬(TopologyByExample.DSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic33 _ _ _ fact1909 («conditional_rule.sum-d-space» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1929 : FirstCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1603 fact1911 («conditional_rule.sum-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1930 : TopologyByExample.ScottTopologySpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1605 fact1914 («conditional_rule.sum-scott» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1931 : SecondCountableTopology ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1602 fact1916 («conditional_rule.sum-second-countable» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1932 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic33 _ _ _ fact1917 («conditional_rule.sum-sober» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1933 : T0Space ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic30 _ _ _ fact1608 fact1919 («conditional_rule.sum-t0» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1934 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.UnitIntervalScottSpace) ⊕ ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) :=
  propLogic33 _ _ _ fact1922 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)) (Y := ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))
theorem fact1935 : ¬(LocallyConnectedSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_locallyConnectedSpace
theorem fact1936 : ¬(LocallyPathConnectedSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1935 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.Tangora)))
theorem fact1937 : ¬(AlexandrovDiscrete TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1936 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.Tangora)))
theorem fact1938 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Tangora := TopologyByExample.Tangora.totallyPathDisconnectedSpace
theorem fact1939 : T1Space TopologyByExample.Tangora :=
  propLogic12 _ _ fact1938 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.Tangora)))
theorem fact1940 : TopologyByExample.TDSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1939 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Tangora)))
theorem fact1941 : ¬(TopologyByExample.CSpace TopologyByExample.Tangora) :=
  propLogic29 _ _ _ fact1940 fact1937 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1942 : ¬(TopologyByExample.BSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1941 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.Tangora)))
theorem fact1943 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.Tangora)) := TopologyByExample.Tangora.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1944 : Nonempty TopologyByExample.Tangora := by
  have h3721 : Nonempty TopologyByExample.Tangora := inferInstance
  exact h3721
theorem fact1945 : ¬(BaireSpace TopologyByExample.Tangora) :=
  have _h3722 : Nonempty TopologyByExample.Tangora := condition1944
  propLogic1 _ _ fact1943 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.Tangora)))
theorem fact1946 : Cardinal.mk TopologyByExample.Tangora = Cardinal.continuum := TopologyByExample.Tangora.cardinality
theorem fact1947 : ¬(Cardinal.mk TopologyByExample.Tangora < Cardinal.continuum) :=
  propLogic95 _ _ fact1946 (fun h1 ↦ «conditional_rule.cardinality-c-implies-not-cardinality-less-than-c» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1948 : ∃ s : Set TopologyByExample.Tangora, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := TopologyByExample.Tangora.exists_closed_discrete_continuum_le
theorem fact1949 : TopologyByExample.SubmetrizableSpace TopologyByExample.Tangora := TopologyByExample.Tangora.submetrizableSpace
theorem fact1950 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1949 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.Tangora)))
theorem fact1951 : T25Space TopologyByExample.Tangora :=
  propLogic2 _ _ fact1950 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.Tangora)))
theorem fact1952 : T2Space TopologyByExample.Tangora :=
  propLogic12 _ _ fact1951 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.Tangora)))
theorem fact1953 : TopologyByExample.KCSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1952 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.Tangora)))
theorem fact1954 : TopologyByExample.CoherentSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1953 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Tangora)))
theorem fact1955 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_pseudocompactSpace
theorem fact1956 : ¬(CountablyCompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1955 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
theorem fact1957 : ¬(CompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1956 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Tangora)))
theorem fact1958 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.Tangora) := TopologyByExample.Tangora.not_semiregularSpace
theorem fact1959 : ¬(RegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1958 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.Tangora)))
theorem fact1960 : ¬(CompletelyRegularSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1959 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1961 : ¬(ZeroDimensionalSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1960 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Tangora)))
theorem fact1962 : ¬(PrespectralSpace TopologyByExample.Tangora) :=
  propLogic51 _ _ _ fact1953 fact1961 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.Tangora)))
theorem fact1963 : PreconnectedSpace TopologyByExample.Tangora := inferInstance
theorem fact1964 : TopologyByExample.SoberSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1952 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.Tangora)))
theorem fact1965 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic41 _ _ _ fact1952 fact1959 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.Tangora)))
theorem fact1966 : ¬(LocallyCompactSpace TopologyByExample.Tangora) :=
  propLogic1 _ _ fact1965 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1967 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.Tangora) :=
  propLogic44 _ _ _ fact1964 fact1966 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.Tangora)))
theorem fact1968 : ¬(Countable TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1947 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (TopologyByExample.Tangora)))
theorem fact1969 : ¬(∀ s : Set TopologyByExample.Tangora, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  propLogic95 _ _ fact1948 (fun h1 ↦ «conditional_rule.closed-discrete-continuum-implies-not-countable-extent» (X := (TopologyByExample.Tangora)) (h1 := h1))
theorem fact1970 : TopologyByExample.DSpace TopologyByExample.Tangora :=
  propLogic12 _ _ fact1939 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Tangora)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact1971 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := by
  have h3764 : (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) → (PreconnectedSpace TopologyByExample.Tangora) → (LocallyConnectedSpace TopologyByExample.Tangora) := by
    clear * -
    let X : Type _ := TopologyByExample.Tangora
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.Tangora := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.Tangora)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.Tangora)
  have h3763 : ¬(∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) := propLogic87 (PreconnectedSpace TopologyByExample.Tangora) (∃ o : LinearOrder TopologyByExample.Tangora, @OrderTopology TopologyByExample.Tangora _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.Tangora) fact1963 fact1935 h3764
  exact h3763
theorem fact1972 : ¬(Finite TopologyByExample.Tangora) :=
  propLogic40 _ _ _ fact1939 fact1971 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.Tangora)))
theorem fact1973 : FirstCountableTopology TopologyByExample.Tangora := inferInstance
theorem fact1974 : ¬(LindelofSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1969 (fun _ ↦ «conditional_rule.lindelof-implies-countable-extent» (X := (TopologyByExample.Tangora)))
theorem fact1975 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1955 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.Tangora)))
theorem fact1976 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Tangora) :=
  propLogic87 _ _ _ fact1963 fact1975 (fun _ _ ↦ «conditional_rule.noetherian-connected-implies-strongly-connected» (X := (TopologyByExample.Tangora)))
theorem fact1977 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Tangora) :=
  propLogic29 _ _ _ fact1940 fact1937 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Tangora)))
theorem fact1978 : ¬(SecondCountableTopology TopologyByExample.Tangora) :=
  propLogic0 _ _ fact1974 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.Tangora)))
theorem fact1979 : T0Space TopologyByExample.Tangora :=
  propLogic12 _ _ fact1939 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Tangora)))
theorem fact1980 : TopologyByExample.WellFilteredSpace TopologyByExample.Tangora :=
  propLogic2 _ _ fact1953 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.Tangora)))
theorem fact1981 : BaireSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1982 : TopologyByExample.CoherentSpace TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1983 : ¬(WeaklyLocallyCompactSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_weaklyLocallyCompactSpace
theorem fact1984 : ¬(CompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1983 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1985 : ¬(LocallyCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1983 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1986 : ¬(PrespectralSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1985 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1987 : Countable TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1988 : T1Space TopologyByExample.UltrafilterCofinite := inferInstance
theorem fact1989 : TopologyByExample.DSpace TopologyByExample.UltrafilterCofinite :=
  propLogic12 _ _ fact1988 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1990 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic62 _ _ _ _ _ fact1987 fact1982 fact1989 fact1985 (fun _ _ _ _ ↦ «conditional_rule.countable-coherent-core-compact-d-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1991 : ¬(Finite TopologyByExample.UltrafilterCofinite) :=
  propLogic0 _ _ fact1984 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1992 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.UltrafilterCofinite) := TopologyByExample.UltrafilterCofinite.not_wellFilteredSpace
theorem fact1993 : ¬(TopologyByExample.KCSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1992 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1994 : ¬(T2Space TopologyByExample.UltrafilterCofinite) :=
  propLogic0 _ _ fact1993 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1995 : ¬(FirstCountableTopology TopologyByExample.UltrafilterCofinite) :=
  propLogic96 _ _ _ _ _ fact1988 fact1982 fact1981 fact1994 (fun _ _ _ _ ↦ «conditional_rule.t1-first-countable-coherent-baire-implies-t2» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1996 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic0 _ _ fact1984 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1997 : ¬(TopologyByExample.SoberSpace TopologyByExample.UltrafilterCofinite) :=
  propLogic1 _ _ fact1992 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1998 : T0Space TopologyByExample.UltrafilterCofinite :=
  propLogic12 _ _ fact1988 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterCofinite)))
theorem fact1999 : ¬(Countable TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_countable
theorem fact2000 : ¬(AlexandrovDiscrete TopologyByExample.UnitIntervalScottSpace) :=
  propLogic84 _ _ _ _ fact1608 fact1602 fact1999 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2001 : ¬(PrespectralSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_prespectralSpace
theorem fact2002 : ¬(TopologyByExample.BSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact2001 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2003 : TopologyByExample.CoreCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic12 _ _ fact1810 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2004 : ¬(TopologyByExample.TDSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_tdSpace
theorem fact2005 : ¬(T1Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact2004 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2006 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact2005 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2007 : ¬(TopologyByExample.KCSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic1 _ _ fact2006 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2008 : LocallyConnectedSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic2 _ _ fact1597 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2009 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.UnitIntervalScottSpace) := TopologyByExample.UnitIntervalScottSpace.not_noetherianSpace
theorem fact2010 : ¬(T2Space TopologyByExample.UnitIntervalScottSpace) :=
  propLogic0 _ _ fact2005 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact2011 : ¬(ZeroDimensionalSpace TopologyByExample.UnitIntervalScottSpace) :=
  propLogic41 _ _ _ fact2008 fact2000 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.UnitIntervalScottSpace)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
