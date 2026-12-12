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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedRayTopologies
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
theorem fact0 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact1 : T2Space Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact2 : T1Space Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact3 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact4 : ¬(DiscreteTopology Circle) :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact5 : ¬(AlexandrovDiscrete Circle) :=
  propLogic3 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (Circle)))
theorem fact6 : TopologyByExample.KCSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Circle)))
theorem fact7 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact8 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic4 _ _ _ _ _ fact7 fact1 fact0 fact3 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact9 : ¬(PrespectralSpace Circle) :=
  propLogic5 _ _ _ fact6 fact8 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (Circle)))
theorem fact10 : ¬(TopologyByExample.BSpace Circle) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Circle)))
theorem fact11 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact12 : RegularSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact13 : BaireSpace Circle :=
  propLogic6 _ _ _ fact11 fact12 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact14 : TopologyByExample.TDSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (Circle)))
theorem fact15 : ¬(TopologyByExample.CSpace Circle) :=
  propLogic7 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Circle)))
theorem fact16 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact17 : LocallyCompactSpace Circle :=
  propLogic8 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact18 : TopologyByExample.CoreCompactSpace Circle :=
  propLogic1 _ _ fact17 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Circle)))
theorem fact19 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact20 : ¬(Countable Circle) :=
  propLogic9 _ _ _ fact4 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact21 : TopologyByExample.DSpace Circle :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Circle)))
theorem fact22 : FirstCountableTopology Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (Circle)))
theorem fact23 : TopologicalSpace.SeparableSpace Circle :=
  propLogic8 _ _ _ fact16 fact7 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact24 : T0Space Circle :=
  propLogic8 _ _ _ fact23 fact19 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact25 : SecondCountableTopology Circle :=
  propLogic10 _ _ _ fact0 fact23 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact26 : ¬(TopologicalSpace.NoetherianSpace Circle) :=
  propLogic11 _ _ _ _ fact24 fact25 fact20 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (Circle)))
theorem fact27 : ¬(TopologyByExample.ScottTopologySpace Circle) :=
  propLogic7 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (Circle)))
theorem fact28 : TopologyByExample.SoberSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Circle)))
theorem fact29 : TopologyByExample.WellFilteredSpace Circle :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Circle)))
theorem fact30 : T0Space (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic12 _ («conditional_rule.smyth-powerdomain-t0» (X := (ℚ)))
theorem fact31 : Countable ℚ := inferInstance
theorem fact32 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact33 : FirstCountableTopology ℚ :=
  propLogic1 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact34 : SecondCountableTopology ℚ :=
  propLogic13 _ _ _ fact31 fact33 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact35 : SecondCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.smyth-powerdomain-second-countable» (X := (ℚ)))
theorem fact36 : ¬(Countable (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_countable
theorem fact37 : ¬(AlexandrovDiscrete (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic14 _ _ _ _ fact30 fact35 fact36 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact38 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact37 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact39 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic16 _ _ fact38 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition40 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := by
  have h67 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := inferInstance
  exact h67
theorem fact41 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h68 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition40
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact42 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic16 _ _ fact41 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact43 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.rat_not_coreCompactSpace
theorem fact44 : ¬(LocallyCompactSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic18 _ _ fact43 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact45 : ¬(TopologyByExample.CSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact46 : ¬(TopologyByExample.BSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact45 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact47 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact46 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact48 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact47 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact49 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact50 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact45 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact51 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact50 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact52 : T2Space ℚ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact53 : TopologyByExample.CoherentSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic19 _ _ fact52 («conditional_rule.smyth-powerdomain-coherent» (X := (ℚ)))
theorem fact54 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact53 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact55 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact54 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact56 : CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact57 : CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact56 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact58 : ¬(PrespectralSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic2 _ _ fact44 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact59 : ¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact58 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact60 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact59 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact61 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic12 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact62 : PreconnectedSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact63 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact43 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact64 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact63 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact65 : ¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact36 («conditional_rule.open-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact66 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact65 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact67 : RegularSpace ℚ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℚ)))
theorem fact68 : TopologyByExample.SoberSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic21 _ _ _ fact52 fact67 («conditional_rule.smyth-powerdomain-sober» (X := (ℚ)))
theorem fact69 : TopologyByExample.WellFilteredSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact70 : TopologyByExample.DSpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic6 _ _ _ fact30 fact69 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact71 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact70 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact72 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact71 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact73 : ¬(CompactSpace (TopologyByExample.SmythPowerdomain ℚ)) := TopologyByExample.SmythPowerdomain.not_compactSpace
theorem fact74 : ¬(Finite (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic18 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact75 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact74 («conditional_rule.open-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact76 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact75 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact77 : FirstCountableTopology (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic1 _ _ fact35 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact78 : FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact77 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact79 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact78 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact80 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic18 _ _ fact73 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact81 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact80 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact81 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact83 : ¬(IndiscreteTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact84 : TopologyByExample.ScottTopologySpace (TopologyByExample.SmythPowerdomain ℚ) :=
  propLogic22 _ _ fact32 («conditional_rule.smyth-powerdomain-scott» (X := (ℚ)))
theorem fact85 : ¬(TopologyByExample.TDSpace (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic23 _ _ _ fact84 fact37 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact86 : ¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact85 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact87 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact86 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact88 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic18 _ _ fact87 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact89 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic18 _ _ fact88 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact90 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic2 _ _ fact89 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact91 : ¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact44 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact92 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic15 _ _ fact91 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact93 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact84 («conditional_rule.open-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact94 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic24 _ _ _ fact93 fact71 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact95 : SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact35 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact96 : SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact95 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact97 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact68 («conditional_rule.open-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact98 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact97 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact99 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact30 («conditional_rule.open-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact100 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact99 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact101 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic23 _ _ _ fact61 fact42 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact102 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact69 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact103 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic20 _ _ fact102 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ))))
theorem fact104 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))) :=
  propLogic25 _ _ _ fact62 fact83 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension (TopologyByExample.SmythPowerdomain ℚ)))))
theorem fact105 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic16 _ _ fact37 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact106 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact46 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact107 : BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact108 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact45 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact109 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact53 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact110 : ¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact111 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact112 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact43 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact113 : ¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact114 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact70 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact115 : ¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact74 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact116 : FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact77 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact117 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h216 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition40
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact118 : ¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact44 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact119 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact80 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact120 : TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic24 _ _ _ fact84 fact70 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact121 : SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact35 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact122 : TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact68 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact123 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  propLogic15 _ _ fact85 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact124 : T0Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact30 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact125 : ¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h233 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition40
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact126 : ¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h236 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition40
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact127 : TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ)) :=
  propLogic20 _ _ fact69 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact128 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.SmythPowerdomain ℚ))) :=
  have _h241 : Nonempty (TopologyByExample.SmythPowerdomain ℚ) := condition40
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.SmythPowerdomain ℚ)))
theorem fact129 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact130 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact131 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic26 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact132 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact131 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact133 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic28 _ _ fact132 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact134 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact135 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact134 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition136 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h255
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition137 : Nonempty TopologyByExample.NatUpperSpace := by
  have h257 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h257
theorem fact138 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h256 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h258 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact135 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact139 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact138 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact140 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact139 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact141 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact140 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact142 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact143 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h269 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h270 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact134 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact144 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact143 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact145 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact144 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact146 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact145 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact147 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact148 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact149 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact150 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact151 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact152 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact150 fact151 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact153 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic1 _ _ fact152 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact154 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact149 fact153 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact155 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact148 fact154 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact156 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact155 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact157 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact158 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact159 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact158 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact160 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact159 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact161 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact160 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact162 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact161 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact163 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact164 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact165 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact166 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact167 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact168 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact169 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact168 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact170 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact171 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact172 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact171 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact173 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact174 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact175 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact174 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact176 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact172 fact175 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact177 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact169 fact176 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact178 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact166 fact177 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact179 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact178 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact180 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact181 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact182 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact183 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact184 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact182 fact183 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact185 : Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact181 fact184 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact186 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact180 fact185 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact187 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact186 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact188 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact189 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h335 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h336 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact188 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact190 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact189 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact191 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact190 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact192 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact191 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact193 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact194 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact193 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact195 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact194 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact196 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact197 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h349 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic16 _ _ fact196 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact198 : ¬(FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact197 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact199 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact198 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact200 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact199 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition201 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h356 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h356
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition202 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h357 : Nonempty TopologyByExample.NatTopScottSpace := condition201
  let : Nonempty TopologyByExample.NatTopScottSpace := h357
  have h355 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h355
theorem fact203 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h358 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition202
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact204 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact171 fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact205 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact168 fact204 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact206 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact165 fact205 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact207 : LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact206 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact208 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ fact159 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact209 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic27 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact210 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact209 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact211 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact210 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact212 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact213 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h380 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h381 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic35 _ _ _ _ _ fact212 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact214 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact213 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact215 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact214 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact216 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic36 _ _ _ fact215 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact217 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic18 _ _ fact196 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact218 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h392 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic16 _ _ fact217 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact219 : ¬(SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact218 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact220 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact219 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact221 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact220 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact222 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact223 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact224 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h403 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h404 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact223 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact225 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact224 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact226 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact225 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact227 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact226 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact228 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact130 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact229 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact228 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact230 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact231 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact232 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact233 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact234 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact235 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact233 fact234 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact236 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic32 _ _ _ fact231 fact235 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact237 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact129 fact236 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact238 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact237 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact239 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h426 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition202
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact240 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h429 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition202
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact241 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h435 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h436 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic35 _ _ _ _ _ fact222 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact242 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic30 _ _ _ fact241 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact243 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact242 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact244 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact243 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact245 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h442 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition202
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact246 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact196 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition247 : Nonempty (TopologyByExample.LineWithOrigins Bool) := by
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  have h451 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h450
    exact (inferInstance))
  let : Nonempty Bool := h451
  have h449 : Nonempty (TopologyByExample.LineWithOrigins Bool) := (by
    let I := Bool
    let h_nontrivial := h450
    let h_nonempty := h451
    exact (inferInstance))
  exact h449
theorem fact248 : ¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h452 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h453 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic37 _ _ _ fact246 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact249 : ¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact248 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact250 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic28 _ _ fact249 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact251 : ¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h460 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h461 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic37 _ _ _ fact135 («conditional_rule.product-b-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact252 : ¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact251 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact253 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact252 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact254 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact255 : ¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h470 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h471 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic37 _ _ _ fact134 («conditional_rule.product-c-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact256 : ¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact255 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact257 : ¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact256 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact258 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact259 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h478 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h479 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic38 _ _ _ _ _ fact258 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact260 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact259 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact261 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact260 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact262 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h489 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h489
  have h490 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h489
    exact (inferInstance))
  let : Nonempty Bool := h490
  (by
    let I := Bool
    let h_nontrivial := h489
    let h_nonempty := h490
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact263 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact264 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic2 _ _ fact263 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact265 : ¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h493 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h494 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic39 _ _ _ fact264 («conditional_rule.product-compact» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact266 : ¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact265 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact267 : ¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact266 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact268 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact269 : ¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h501 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h502 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic39 _ _ _ fact268 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact270 : ¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact269 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact271 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact270 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact272 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact273 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact274 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact273 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact275 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact274 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact276 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact277 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact278 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact277 fact172 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact279 : TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact275 fact278 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact280 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ fact279 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact281 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact282 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact281 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact283 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic18 _ _ fact262 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact284 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic41 _ _ _ fact282 fact283 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact285 : ¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h531 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h532 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic39 _ _ _ fact284 («conditional_rule.product-countable» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact286 : ¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact285 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact287 : ¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact286 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact288 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact289 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact290 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact291 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic6 _ _ _ fact288 fact290 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact292 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact293 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact294 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact295 : TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact293 fact294 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact296 : TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact291 fact295 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact297 : TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ fact296 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact298 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact299 : ¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h554 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h555 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic37 _ _ _ fact298 («conditional_rule.product-finite» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact300 : ¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact299 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact301 : ¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact300 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact302 : ¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h562 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  propLogic16 _ _ fact196 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact303 : ¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact302 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact304 : ¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact303 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition305 : Nonempty TopologyByExample.SpecRealSpace := by
  have h568 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h568
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition306 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := by
  have h569 : Nonempty TopologyByExample.SpecRealSpace := condition305
  let : Nonempty TopologyByExample.SpecRealSpace := h569
  have h567 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := inferInstance
  exact h567
theorem fact307 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h570 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition306
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact308 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic18 _ _ fact258 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact309 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h577 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h578 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic39 _ _ _ fact308 («conditional_rule.product-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact310 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact309 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact311 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact310 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact312 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h585 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h586 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic42 _ _ _ _ _ fact212 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact313 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact312 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact314 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic36 _ _ _ fact313 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact315 : ¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h593 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  propLogic16 _ _ fact217 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact316 : ¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact315 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact317 : ¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact316 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact318 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h600 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h601 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic37 _ _ _ fact223 («conditional_rule.product-sober» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact319 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact320 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact319 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact321 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact322 : ¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic27 _ _ _ fact321 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact323 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact322 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact324 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact325 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact324 fact233 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact326 : T0Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact288 fact325 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact327 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic33 _ _ fact326 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact328 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h618 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition306
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact329 : ¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h621 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition306
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact330 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h626 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h627 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic42 _ _ _ _ _ fact222 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact331 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact330 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact332 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  propLogic31 _ _ fact331 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact333 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) :=
  have _h632 : Nonempty ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) := condition306
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))
theorem fact334 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h636 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h637 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h636
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h637
  (by
    let X := ℝ
    let h_continuum := h636
    let h_uncountable := h637
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact335 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact334 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact336 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact337 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact338 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact339 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact340 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic43 _ _ _ fact337 fact339 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact341 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact342 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact343 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact344 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact345 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact346 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact343 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact347 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact348 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact347 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact349 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h659 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h660 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h659
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h660
  (by
    let X := ℝ
    let h_continuum := h659
    let h_uncountable := h660
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact350 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h662 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h663 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h662
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h663
  have h664 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h662
    let h_uncountable := h663
    exact (inferInstance))
  let : Infinite ℝ := h664
  (by
    let X := ℝ
    let h_continuum := h662
    let h_uncountable := h663
    let h_infinite := h664
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact351 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic44 _ _ _ _ fact336 fact349 fact350 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact352 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic18 _ _ fact334 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact353 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact354 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact355 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic7 _ _ _ fact355 fact335 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact357 : T0Space (CofiniteTopology ℝ) :=
  propLogic1 _ _ fact336 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact358 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h679 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h680 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h679
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h680
  have h681 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h679
    let h_uncountable := h680
    exact (inferInstance))
  let : Infinite ℝ := h681
  (by
    let X := ℝ
    let h_continuum := h679
    let h_uncountable := h680
    let h_infinite := h681
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact359 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic18 _ _ fact358 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact360 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic45 _ _ _ fact357 fact359 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact361 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact362 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact363 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact364 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact362 fact363 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact365 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact366 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact367 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact366 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact368 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact369 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact370 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact371 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact372 : TopologyByExample.CoherentSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact371 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (WithDiscreteTopology ℝ)))
theorem fact373 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h711 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h711
  have h712 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h711
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h712
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h711
    let h_infinite := h712
    exact (Infinite.not_finite))
theorem fact374 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact361 fact373 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact375 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact365 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact376 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact369 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact377 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact378 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact376 fact377 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact379 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact378 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact380 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h725 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h725
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h725
    exact (not_countable))
theorem fact381 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact382 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact381 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact383 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact369 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact384 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ fact374 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact385 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact361 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact386 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact368 fact382 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact387 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact385 fact380 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact388 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact370 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact389 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact385 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact390 : TopologyByExample.TDSpace (WithDiscreteTopology ℝ) :=
  propLogic46 _ _ _ fact389 fact364 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (WithDiscreteTopology ℝ)))
theorem fact391 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
theorem fact392 : ¬(FirstCountableTopology TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_firstCountableTopology
theorem fact393 : ¬(FirstCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic47 _ _ _ fact392 («conditional_rule.alexandroff-duplicate-first-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact394 : ¬(AlexandrovDiscrete (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact395 : ¬(WeaklyLocallyCompactSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_weaklyLocallyCompactSpace
theorem fact396 : ¬(LocallyCompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact397 : ¬(PrespectralSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact396 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact398 : ¬(PrespectralSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic15 _ _ fact397 («conditional_rule.alexandroff-duplicate-compact-open-basis» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact399 : ¬(TopologyByExample.BSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact400 : BaireSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic12 _ («conditional_rule.alexandroff-duplicate-baire» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact401 : ¬(LocallyCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic15 _ _ fact396 («conditional_rule.alexandroff-duplicate-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact402 : ¬(TopologyByExample.CSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact403 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CountableCoreExample.Point) := TopologyByExample.CountableCoreExample.not_coherentSpace
theorem fact404 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic16 _ _ fact403 («conditional_rule.alexandroff-duplicate-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact405 : ¬(CompactSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact406 : ¬(CompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic15 _ _ fact405 («conditional_rule.alexandroff-duplicate-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact407 : TopologyByExample.CoreCompactSpace TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact408 : TopologyByExample.CoreCompactSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic20 _ _ fact407 («conditional_rule.alexandroff-duplicate-core-compact» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact409 : Countable TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact410 : Countable (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic20 _ _ fact409 («conditional_rule.alexandroff-duplicate-countable» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact411 : T1Space TopologyByExample.CountableCoreExample.Point := inferInstance
theorem fact412 : T1Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic20 _ _ fact411 («conditional_rule.alexandroff-duplicate-t1» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact413 : TopologyByExample.DSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact414 : ¬(Finite (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic18 _ _ fact406 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact415 : ¬(TopologyByExample.KCSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic18 _ _ fact404 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact416 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic18 _ _ fact406 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact417 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic48 _ _ _ _ fact410 fact408 fact401 (fun _ _ _ ↦ «conditional_rule.countable-core-compact-scott-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact418 : ¬(SecondCountableTopology (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic18 _ _ fact393 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact419 : ¬(TopologyByExample.SoberSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic45 _ _ _ fact408 fact401 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact420 : TopologyByExample.TDSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic1 _ _ fact412 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact421 : T0Space TopologyByExample.CountableCoreExample.Point :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact422 : T0Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point) :=
  propLogic20 _ _ fact421 («conditional_rule.alexandroff-duplicate-t0» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact423 : ¬(TopologyByExample.KCSpace TopologyByExample.CountableCoreExample.Point) :=
  propLogic18 _ _ fact403 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact424 : ¬(T2Space TopologyByExample.CountableCoreExample.Point) :=
  propLogic18 _ _ fact423 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact425 : ¬(T2Space (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic15 _ _ fact424 («conditional_rule.alexandroff-duplicate-t2» (X := (TopologyByExample.CountableCoreExample.Point)))
theorem fact426 : ¬(TotallySeparatedSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic18 _ _ fact425 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact427 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic45 _ _ _ fact408 fact401 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact428 : ¬(ZeroDimensionalSpace (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) :=
  propLogic45 _ _ _ fact422 fact426 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
theorem fact429 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact430 : T2Space TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact429 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact431 : T1Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact432 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
theorem fact433 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact432 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact434 : ¬(AlexandrovDiscrete TopologyByExample.ErdosSpace) :=
  propLogic3 _ _ _ fact431 fact433 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
theorem fact435 : TopologyByExample.KCSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ErdosSpace)))
theorem fact436 : ¬(PrespectralSpace TopologyByExample.ErdosSpace) :=
  propLogic5 _ _ _ fact435 fact432 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact437 : ¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
theorem fact438 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition439 : Nonempty TopologyByExample.ErdosSpace := by
  have h825 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h825
theorem fact440 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h826 : Nonempty TopologyByExample.ErdosSpace := condition439
  propLogic2 _ _ fact438 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
theorem fact441 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
theorem fact442 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
theorem fact443 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
theorem fact444 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic25 _ _ _ fact442 fact443 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact445 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact444 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact446 : ¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact445 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact447 : TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact435 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ErdosSpace)))
theorem fact448 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact449 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact430 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
theorem fact450 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic26 _ _ _ fact449 fact445 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact451 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ fact443 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact452 : TopologyByExample.DSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ErdosSpace)))
theorem fact453 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic18 _ _ fact448 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact454 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact441 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact455 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic18 _ _ fact448 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact456 : TopologyByExample.TDSpace TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ErdosSpace)))
theorem fact457 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace) :=
  propLogic7 _ _ _ fact456 fact434 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ErdosSpace)))
theorem fact458 : T0Space TopologyByExample.ErdosSpace :=
  propLogic1 _ _ fact431 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact459 : TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace :=
  propLogic0 _ _ fact435 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ErdosSpace)))
theorem fact460 : T1Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.t1Space_hyperfilter
theorem fact461 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.UltrafilterTopology.not_weaklyLocallyCompactSpace_hyperfilter
theorem fact462 : ¬(DiscreteTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact463 : ¬(AlexandrovDiscrete (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ _ fact460 fact462 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact464 : TopologyByExample.AnticompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.anticompactSpace_hyperfilter
theorem fact465 : ¬(LocallyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact466 : ¬(TopologyByExample.CSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact467 : ¬(TopologyByExample.BSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact466 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact468 : PreirreducibleSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := TopologyByExample.UltrafilterTopology.preirreducibleSpace_hyperfilter
theorem fact469 : Countable (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) := inferInstance
theorem fact470 : TopologyByExample.MetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact469 fact460 (fun _ _ ↦ «conditional_rule.countable-t1-implies-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact471 : TopologyByExample.CountablyMetacompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact470 (fun _ ↦ «conditional_rule.metacompact-implies-countably-metacompact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact472 : LindelofSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact469 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact473 : ¬(CompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact461 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact474 : ¬(CountablyCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact472 fact473 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact475 : ¬(¬ IsMeagre (Set.univ : Set (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) :=
  propLogic49 _ _ _ _ fact468 fact471 fact474 (fun h1 _ _ ↦ «conditional_rule.nonmeagre-hyperconnected-countably-metacompact-implies-countably-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h1 := h1))
theorem fact476 : ¬(Subsingleton (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact462 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact477 : ¬(BaireSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic50 _ _ _ fact475 fact476 (fun _ h2 ↦ «conditional_rule.baire-not-second-category-implies-subsingleton» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) (h2 := h2))
theorem fact478 : TopologyByExample.KCSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact464 fact460 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact479 : TopologyByExample.CoherentSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact478 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact480 : ¬(PrespectralSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact465 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact481 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact482 : ¬(TopologyByExample.UltraconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic23 _ _ _ fact470 fact473 (fun _ _ ↦ «conditional_rule.ultraconnected-metacompact-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact483 : ¬(NormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic43 _ _ _ fact481 fact482 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact484 : ¬(CompletelyNormalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact483 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact485 : TopologyByExample.WellFilteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact478 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact486 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic26 _ _ _ fact485 fact465 (fun _ _ ↦ «conditional_rule.well-filtered-core-compact-implies-locally-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact487 : TopologyByExample.DSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact488 : ¬(Finite (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact473 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact489 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic10 _ _ _ fact464 fact460 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact490 : ¬(FrechetUrysohnSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact489 fact462 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact491 : ¬(FirstCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic2 _ _ fact490 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact492 : LocallyConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic0 _ _ fact468 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact493 : TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic13 _ _ _ fact469 fact460 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact494 : ¬(LocallyPathConnectedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact493 fact462 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact495 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact473 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact496 : T0Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact497 : ¬(TopologyByExample.SoberSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) := TopologyByExample.DomainTheorySeedValues.freeUltrafilterTopology_not_soberSpace
theorem fact498 : ¬(TopologyByExample.ScatteredSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic3 _ _ _ fact496 fact497 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact499 : TopologyByExample.TDSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact500 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic7 _ _ _ fact499 fact463 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact501 : ¬(SecondCountableTopology (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact491 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact502 : ¬(T2Space (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact497 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact503 : ¬(TotallySeparatedSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic18 _ _ fact502 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact504 : ¬(ZeroDimensionalSpace (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))) :=
  propLogic45 _ _ _ fact496 fact503 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))
theorem fact505 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact506 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact507 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact508 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact506 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact509 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact510 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact511 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact512 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact509 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact513 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact514 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic1 _ _ fact513 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact515 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact516 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact517 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact518 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic0 _ _ fact505 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact519 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic7 _ _ _ fact509 fact517 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact520 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact521 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic13 _ _ _ fact515 fact518 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact522 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact523 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic51 _ _ _ fact522 fact516 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact524 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic2 _ _ fact523 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact525 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic46 _ _ _ fact522 fact505 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact526 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact527 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic18 _ _ fact526 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact528 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic18 _ _ fact527 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact529 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic45 _ _ _ fact522 fact528 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact530 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact246 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact531 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact135 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact532 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact533 : ¬(BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact532 («conditional_rule.open-extension-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact534 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact134 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact535 : TopologyByExample.CoherentSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact536 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact535 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact537 : PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact170 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact538 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact172 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact539 : Countable (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact182 («conditional_rule.open-extension-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact540 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact294 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact541 : ¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact298 («conditional_rule.open-extension-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact542 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact196 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact543 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h997 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact544 : LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact171 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact545 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact212 («conditional_rule.open-extension-scott» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact546 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact217 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact547 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact223 («conditional_rule.open-extension-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact548 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact549 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact548 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact550 : T0Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic33 _ _ fact233 («conditional_rule.open-extension-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact551 : ¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1014 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact552 : ¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1017 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact553 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic31 _ _ fact222 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact554 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1022 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact555 : BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact342 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℝ)))
theorem fact556 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact344 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℝ)))
theorem fact557 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact346 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact558 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact348 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact559 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact337 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℝ)))
theorem fact560 : ¬(FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact334 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition561 : Nonempty (CofiniteTopology ℝ) := by
  have h1038 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h1039 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h1038
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h1039
  have h1040 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h1038
    let h_uncountable := h1039
    exact (inferInstance))
  let : Infinite ℝ := h1040
  have h1037 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h1038
    let h_uncountable := h1039
    let h_infinite := h1040
    exact (inferInstance))
  exact h1037
theorem fact562 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1041 : Nonempty (CofiniteTopology ℝ) := condition561
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℝ)))
theorem fact563 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact347 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact564 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact339 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℝ)))
theorem fact565 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact355 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℝ)))
theorem fact566 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ)) :=
  propLogic33 _ _ fact357 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℝ)))
theorem fact567 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1052 : Nonempty (CofiniteTopology ℝ) := condition561
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℝ)))
theorem fact568 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1055 : Nonempty (CofiniteTopology ℝ) := condition561
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℝ)))
theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  propLogic31 _ _ fact338 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact570 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℝ))) :=
  have _h1060 : Nonempty (CofiniteTopology ℝ) := condition561
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℝ)))
theorem fact571 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact572 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact573 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact572 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact574 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic3 _ _ _ fact571 fact573 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition575 : Nonempty (CofiniteTopology ℕ) := by
  have h1069 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1069
  have h1068 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1069
    exact (inferInstance))
  exact h1068
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition576 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1071 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1071
theorem fact577 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1070 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1072 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact574 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact578 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact577 («conditional_rule.open-extension-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact579 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact580 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic2 _ _ fact579 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact581 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1079 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1080 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact580 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact582 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact581 («conditional_rule.open-extension-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact583 : Countable (CofiniteTopology ℕ) :=
  have h1088 : Countable ℕ := inferInstance
  let : Countable ℕ := h1088
  (by
    let X := ℕ
    let h_countable := h1088
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact584 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact585 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h1091 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1091
  (by
    let X := ℕ
    let h_infinite := h1091
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact586 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic52 _ _ _ _ fact583 fact584 fact585 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
theorem fact587 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h1093 : Nonempty (CofiniteTopology ℕ) := condition575
  propLogic2 _ _ fact586 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact588 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1095 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1096 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic53 _ _ _ _ _ _ _ fact587 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact589 : ¬(BaireSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact588 («conditional_rule.open-extension-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact590 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1101 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1102 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact579 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact591 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact590 («conditional_rule.open-extension-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact592 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact593 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1107 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1108 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic54 _ _ _ _ _ fact592 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact594 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact593 («conditional_rule.open-extension-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact595 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact596 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1113 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1114 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact595 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact597 : ¬(Countable (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact596 («conditional_rule.open-extension-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact598 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact599 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact600 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact598 fact599 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact601 : TopologyByExample.DSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ fact600 («conditional_rule.open-extension-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact602 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic18 _ _ fact595 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact603 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1129 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1130 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact602 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact604 : ¬(Finite (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact603 («conditional_rule.open-extension-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact605 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h1137 : Countable ℕ := inferInstance
  let : Countable ℕ := h1137
  (by
    let X := ℕ
    let h_countable := h1137
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact606 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact605 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact607 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact608 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact607 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact609 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact606 fact608 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact610 : FirstCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ fact609 («conditional_rule.open-extension-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition611 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h1145 : Nonempty (CofiniteTopology ℕ) := condition575
  let : Nonempty (CofiniteTopology ℕ) := h1145
  have h1146 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h1146
  have h1144 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h1144
theorem fact612 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h1147 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact613 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact614 : ¬(TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1151 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1152 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic34 _ _ _ fact613 («conditional_rule.product-noetherian» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact615 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact614 («conditional_rule.open-extension-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact616 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact617 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1157 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1158 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic55 _ _ _ _ _ fact616 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact618 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact617 («conditional_rule.open-extension-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact619 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact605 fact607 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact620 : SecondCountableTopology (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ fact619 («conditional_rule.open-extension-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact621 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact622 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact621 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact623 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1169 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1170 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic29 _ _ _ fact622 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact624 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact623 («conditional_rule.open-extension-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact625 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact626 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact627 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact625 fact626 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact628 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ fact627 («conditional_rule.open-extension-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact629 : T0Space (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact584 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact630 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact571 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact631 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact629 fact630 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact632 : T0Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  propLogic33 _ _ fact631 («conditional_rule.open-extension-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact633 : ¬(T1Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h1190 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact634 : ¬(T2Space (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h1193 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact635 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1197 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1198 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic35 _ _ _ _ _ fact621 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact636 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  propLogic31 _ _ fact635 («conditional_rule.open-extension-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact637 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) :=
  have _h1202 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)) := condition611
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
theorem fact638 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact639 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact638 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact640 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic30 _ _ _ fact639 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact641 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic31 _ _ fact640 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact642 : CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic12 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact643 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact644 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic27 _ _ _ fact643 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact645 : ¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic31 _ _ fact644 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact646 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact647 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic1 _ _ fact646 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact648 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact649 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact650 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact651 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact650 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact652 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact649 fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact653 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact647 fact652 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact654 : FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic33 _ _ fact653 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact655 : TopologyByExample.ScottTopologySpace TopologyByExample.RealScottSpace := inferInstance
theorem fact656 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact657 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact656 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact658 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact659 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact657 fact658 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact660 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact661 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact659 fact660 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact662 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact655 fact661 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact663 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic33 _ _ fact662 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact664 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact665 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic13 _ _ _ fact664 fact649 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact666 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact665 fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact667 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact646 fact666 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact668 : SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic33 _ _ fact667 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact669 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact670 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic51 _ _ _ fact669 fact643 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact671 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact670 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact672 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic27 _ _ _ fact671 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact673 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic31 _ _ fact672 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact674 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact675 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact674 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact676 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact677 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact675 fact676 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact678 : T0Space ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic32 _ _ _ fact669 fact677 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact679 : T0Space (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic33 _ _ fact678 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact680 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))) :=
  propLogic27 _ _ _ fact670 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact681 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace))))) :=
  propLogic31 _ _ fact680 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.RealScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.TwoChainsTopScottSpace)))))
theorem fact682 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact683 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h1272 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h1271 : T2Space TopologyByExample.OpenLongRay := propLogic0 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact682 h1272
    exact h1271
theorem fact684 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
theorem fact685 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact683 fact684 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
theorem fact686 : LocallyCompactSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ fact685 fact684 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact687 : TopologyByExample.CoreCompactSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact686 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact688 : TopologyByExample.KCSpace TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact683 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OpenLongRay)))
theorem fact689 : T1Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact683 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact690 : T0Space TopologyByExample.OpenLongRay :=
  propLogic1 _ _ fact689 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
theorem fact691 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact692 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact693 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact694 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic14 _ _ _ _ fact691 fact692 fact693 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact695 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact696 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact695 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact697 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact696 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact698 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact699 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic13 _ _ _ fact696 fact698 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact700 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact699 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact701 : BaireSpace TopologyByExample.PowerNatScottSpace :=
  propLogic6 _ _ _ fact697 fact700 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact702 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact703 : CompactSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact704 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic0 _ _ fact695 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact705 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact697 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact706 : ¬(Finite TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ fact693 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact707 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic1 _ _ fact692 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact708 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact709 : ¬(T1Space TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ fact708 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact710 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ fact709 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact711 : ¬(TopologyByExample.KCSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic2 _ _ fact710 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact712 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_noetherianSpace
theorem fact713 : TopologyByExample.ScottTopologySpace TopologyByExample.PowerNatScottSpace :=
  propLogic13 _ _ _ fact696 fact698 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact714 : ¬(T2Space TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ fact709 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact715 : ¬(TotallySeparatedSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic18 _ _ fact714 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact716 : ¬(ZeroDimensionalSpace TopologyByExample.PowerNatScottSpace) :=
  propLogic45 _ _ _ fact691 fact715 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact717 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1318 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic53 _ _ _ _ _ _ _ fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact718 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1321 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1322 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic54 _ _ _ _ _ fact592 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact719 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact720 : PrespectralSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact170 fact719 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact721 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic0 _ _ fact719 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact722 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic1 _ _ fact721 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact723 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact172 fact722 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact724 : TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact294 fact599 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact725 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1335 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic16 _ _ fact196 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact726 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic2 _ _ fact222 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact727 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1340 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1341 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic57 _ _ _ fact726 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact728 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact171 fact721 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact729 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1346 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1347 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic29 _ _ _ fact223 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact730 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact548 fact626 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact731 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact233 fact630 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact732 : T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic6 _ _ _ fact232 fact571 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact733 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic1 _ _ fact150 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact734 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic18 _ _ fact532 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact735 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic58 _ _ _ _ fact733 fact182 fact734 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact736 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1362 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic29 _ _ _ fact735 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact737 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1366 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1367 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic35 _ _ _ _ _ fact222 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact738 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic18 _ _ fact735 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact739 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic45 _ _ _ fact233 fact738 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact740 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1374 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1375 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  propLogic29 _ _ _ fact739 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact741 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1378 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1379 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact246 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact742 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1382 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1383 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic53 _ _ _ _ _ _ _ fact532 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact743 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact744 : CompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact733 fact743 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact745 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1390 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1391 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact298 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact746 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1394 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1395 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic57 _ _ _ fact726 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact747 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic46 _ _ _ fact234 fact173 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact748 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact548 fact747 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact749 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact750 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1402 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1403 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact749 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact751 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1406 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1407 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact735 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact752 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1410 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  have _h1411 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact739 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact753 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1414 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1415 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact574 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact754 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1418 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1419 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact580 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact755 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact756 : ¬(BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1422 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1423 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic59 _ _ _ _ _ _ _ fact755 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact757 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1426 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1427 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact579 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact758 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1430 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1431 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic60 _ _ _ _ _ fact592 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact759 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact760 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact759 fact743 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact761 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact762 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact719 fact761 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact763 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact722 fact175 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact764 : ¬(Countable ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1442 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1443 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact595 («conditional_rule.product-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact765 : ¬(TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1446 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1447 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact188 («conditional_rule.product-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact766 : ¬(Finite ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1450 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1451 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact602 («conditional_rule.product-finite» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact767 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact768 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact608 fact767 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact769 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic18 _ _ fact592 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact770 : ¬(TopologyByExample.KCSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1460 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1461 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic57 _ _ _ fact769 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact771 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact721 fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact772 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1466 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1467 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact613 («conditional_rule.product-noetherian» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact773 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1470 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1471 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic35 _ _ _ _ _ fact616 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact774 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic13 _ _ _ fact183 fact767 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact775 : SecondCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact607 fact774 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact776 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic51 _ _ _ fact234 fact188 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact777 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact778 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1482 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1483 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact777 («conditional_rule.product-sober» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact779 : TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact626 fact747 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact780 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact630 fact234 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact781 : ¬(T1Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1490 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1491 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact749 («conditional_rule.product-t1» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact782 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic18 _ _ fact769 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact783 : ¬(T2Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1496 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1497 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact782 («conditional_rule.product-t2» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact784 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1500 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1501 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic55 _ _ _ _ _ fact776 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact785 : ¬(ZeroDimensionalSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) :=
  have _h1504 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition576
  have _h1505 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic29 _ _ _ fact572 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact786 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact787 : TopologyByExample.BSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact788 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact789 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact790 : TopologyByExample.BSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact787 fact789 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact791 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1516 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h1517 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1516
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h1516
    let h_countable_bounded := h1517
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact792 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact793 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact789 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact794 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact795 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic13 _ _ _ fact793 fact794 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact796 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact795 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition797 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h1527 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h1528 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1527
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h1528
  have h1526 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1527
    let h_nonempty := h1528
    exact (inferInstance))
  exact h1526
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1530 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1530
theorem fact799 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1529 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1531 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic61 _ _ _ _ _ _ _ fact791 fact792 fact796 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact800 : TopologyByExample.CSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact801 : TopologyByExample.CSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact800 fact793 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact802 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact803 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1538 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic54 _ _ _ _ _ fact802 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact804 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1543 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h1543
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact805 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact806 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact804 fact805 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact807 : PrespectralSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact808 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact789 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact809 : PrespectralSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact807 fact808 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact810 : LocallyCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact811 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact810 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact812 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic1 _ _ fact792 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact813 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact811 fact812 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact814 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact815 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h1563 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h1563
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h1563
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact816 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic62 _ _ _ _ fact814 fact786 fact815 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact817 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact818 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact816 fact817 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact819 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact820 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1567 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1568 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact819 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact821 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact815 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact822 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic0 _ _ fact788 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact823 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact821 fact822 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact824 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic51 _ _ _ fact814 fact819 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact825 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact824 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact826 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1581 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1582 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic57 _ _ _ fact825 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact827 : LocallyCompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact810 fact792 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact828 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_scottTopologySpace
theorem fact829 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1587 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1588 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic35 _ _ _ _ _ fact828 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact830 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic13 _ _ _ fact817 fact822 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact831 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact815 fact830 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact832 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact824 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact833 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1597 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1598 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact832 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact834 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic46 _ _ _ fact814 fact786 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact835 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact836 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic46 _ _ _ fact835 fact788 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact837 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact834 fact836 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact838 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact814 fact835 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact839 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ fact819 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact840 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1611 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1612 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact839 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact841 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ fact839 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact842 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1617 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1618 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact841 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact843 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1621 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1622 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic35 _ _ _ _ _ fact824 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact844 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact845 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact844 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact847 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact846 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact848 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic25 _ _ _ fact845 fact847 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact849 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic2 _ _ fact848 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact850 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic18 _ _ fact849 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact851 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1636 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition797
  have _h1637 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact850 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact852 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact853 : AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact852 fact788 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact854 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact855 : TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact854 fact789 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact856 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1648 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h1648
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition857 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h1650 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h1651 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1650
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h1651
  have h1649 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1650
    let h_nonempty := h1651
    exact (inferInstance))
  exact h1649
theorem fact858 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h1652 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1653 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic61 _ _ _ _ _ _ _ fact856 fact792 fact796 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact859 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact854 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact860 : TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact859 fact793 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact861 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1660 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1661 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic54 _ _ _ _ _ fact802 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact862 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h1665 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h1665
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact863 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact862 fact805 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact864 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact865 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact864 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact866 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact865 fact808 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact867 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact868 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact867 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact869 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact868 fact812 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact870 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h1680 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h1680
  have h1681 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h1680
    let h_countable_bounded := h1681
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact871 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact872 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1683 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1684 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact871 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact873 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact874 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1687 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1688 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact873 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact875 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact876 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact875 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact877 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1693 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1694 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact876 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact878 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact852 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact879 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact878 fact822 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact880 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact881 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic51 _ _ _ fact880 fact873 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact882 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact881 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact883 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1706 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1707 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic57 _ _ _ fact882 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact884 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact867 fact792 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact885 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic18 _ _ fact802 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact886 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1714 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1715 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic34 _ _ _ fact885 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact887 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1718 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1719 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic35 _ _ _ _ _ fact875 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact888 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact870 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact889 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1724 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic16 _ _ fact888 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact890 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact881 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact891 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1729 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1730 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact890 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact892 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic46 _ _ _ fact880 fact852 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact893 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact892 fact836 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact894 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact880 fact835 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact895 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact873 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact896 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1741 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1742 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact895 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact897 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact895 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact898 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1747 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact897 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact899 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1751 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1752 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic35 _ _ _ _ _ fact881 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact900 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact901 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact900 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact902 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact901 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact903 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ fact888 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact904 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic26 _ _ _ fact902 fact903 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact905 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic18 _ _ fact904 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact906 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1766 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition857
  have _h1767 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact905 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact907 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h1773 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1773
  (by
    let X := ℕ
    let h_infinite := h1773
    exact (inferInstance))
theorem fact908 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h1775 : Countable ℕ := inferInstance
  let : Countable ℕ := h1775
  have h1776 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1776
  (by
    let X := ℕ
    let h_countable := h1775
    let h_infinite := h1776
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact909 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic41 _ _ _ fact907 fact908 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact910 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact909 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact911 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1779 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1780 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact910 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact912 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic43 _ _ _ fact598 fact622 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact913 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact912 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact914 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1787 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1788 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact913 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact915 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1791 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1792 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic53 _ _ _ _ _ _ _ fact587 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact916 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1795 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1796 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact912 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact917 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact918 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact917 fact272 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact919 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic1 _ _ fact918 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact920 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact921 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact922 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact920 fact921 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact923 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact917 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact924 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact923 fact273 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact925 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact923 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact926 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic1 _ _ fact925 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact927 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact926 fact275 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact928 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact929 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1818 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1819 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic34 _ _ _ fact928 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact930 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact598 fact291 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact931 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact932 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic18 _ _ fact931 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact933 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact932 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact934 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1828 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1829 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact933 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact935 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact936 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1832 : Nonempty (CofiniteTopology ℕ) := condition575
  propLogic16 _ _ fact935 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact937 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ fact621 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact938 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1837 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1838 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic57 _ _ _ fact937 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact939 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact925 fact274 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact940 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic7 _ _ _ fact625 fact910 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact941 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1845 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1846 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic35 _ _ _ _ _ fact940 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact942 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic18 _ _ fact935 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact943 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1851 : Nonempty (CofiniteTopology ℕ) := condition575
  propLogic16 _ _ fact942 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact944 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1854 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1855 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact622 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact945 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1858 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1859 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic34 _ _ _ fact321 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact946 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic6 _ _ _ fact629 fact288 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact947 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic18 _ _ fact321 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact948 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1866 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1867 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic34 _ _ _ fact947 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact949 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h1871 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1871
  (by
    let X := ℕ
    let h_infinite := h1871
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact950 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1872 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1873 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact949 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact951 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1876 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic35 _ _ _ _ _ fact621 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact952 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact953 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h1881 : Nonempty (CofiniteTopology ℕ) := condition575
  propLogic63 _ _ _ _ _ _ fact920 fact605 fact584 fact585 fact952 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact954 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1883 : Nonempty (CofiniteTopology ℕ) := condition575
  have _h1884 : Nonempty TopologyByExample.SpecRealSpace := condition305
  propLogic29 _ _ _ fact953 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact955 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact956 : ¬(Subsingleton Bool) :=
  have h1893 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1893
  (by
    let X := Bool
    let h_nontrivial := h1893
    exact (not_subsingleton X))
theorem fact957 : ¬(PreconnectedSpace Bool) :=
  propLogic5 _ _ _ fact955 fact956 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact958 : ¬(TopologyByExample.PathPreconnectedSpace Bool) :=
  propLogic18 _ _ fact957 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Bool)))
theorem fact959 : ¬(LocallyPathConnectedSpace (ℕ → Bool)) :=
  propLogic64 _ _ _ fact958 («conditional_rule.countable-power-locally-path-connected» (X := (Bool)))
theorem fact960 : ¬(AlexandrovDiscrete (ℕ → Bool)) :=
  propLogic2 _ _ fact959 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition961 : Nonempty ℕ := by
  have h1899 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1899
  have h1898 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h1899
    exact (inferInstance))
  exact h1898
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition962 : Nonempty (ℕ → Bool) := by
  have h1901 : Nonempty (ℕ → Bool) := inferInstance
  exact h1901
theorem fact963 : ¬(AlexandrovDiscrete ((ℕ) × (ℕ → Bool))) :=
  have _h1900 : Nonempty ℕ := condition961
  have _h1902 : Nonempty (ℕ → Bool) := condition962
  propLogic34 _ _ _ fact960 («conditional_rule.product-alexandrov» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact964 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact965 : T2Space Bool :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact966 : T1Space Bool :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact967 : T1Space (ℕ → Bool) :=
  propLogic33 _ _ fact966 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact968 : TopologyByExample.TDSpace (ℕ → Bool) :=
  propLogic1 _ _ fact967 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℕ → Bool)))
theorem fact969 : ¬(TopologyByExample.CSpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact968 fact960 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact970 : ¬(TopologyByExample.BSpace (ℕ → Bool)) :=
  propLogic2 _ _ fact969 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ → Bool)))
theorem fact971 : ¬(TopologyByExample.BSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1919 : Nonempty ℕ := condition961
  have _h1920 : Nonempty (ℕ → Bool) := condition962
  propLogic34 _ _ _ fact970 («conditional_rule.product-b-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact972 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact973 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact972 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact974 : BaireSpace ℕ :=
  propLogic1 _ _ fact973 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact975 : RegularSpace Bool :=
  propLogic0 _ _ fact964 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact976 : RegularSpace (ℕ → Bool) :=
  propLogic33 _ _ fact975 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact977 : Finite Bool :=
  have h1936 : Finite Bool := inferInstance
  let : Finite Bool := h1936
  (by
    let X := Bool
    let h_finite := h1936
    exact (inferInstance))
theorem fact978 : CompactSpace Bool :=
  propLogic1 _ _ fact977 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact979 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic65 _ _ fact978 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact980 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic6 _ _ _ fact976 fact979 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact981 : TopologyByExample.KCSpace Bool :=
  propLogic1 _ _ fact965 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact982 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic0 _ _ fact981 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact983 : TopologyByExample.WellFilteredSpace (ℕ → Bool) :=
  propLogic33 _ _ fact982 («conditional_rule.countable-power-well-filtered» (X := (Bool)))
theorem fact984 : BaireSpace ((ℕ) × (ℕ → Bool)) :=
  have _h1946 : Nonempty ℕ := condition961
  have _h1947 : Nonempty (ℕ → Bool) := condition962
  propLogic61 _ _ _ _ _ _ _ fact974 fact980 fact983 («conditional_rule.product-baire-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact985 : ¬(TopologyByExample.CSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1950 : Nonempty ℕ := condition961
  have _h1951 : Nonempty (ℕ → Bool) := condition962
  propLogic34 _ _ _ fact969 («conditional_rule.product-c-space» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact986 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact987 : T2Space ℕ :=
  propLogic0 _ _ fact986 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact988 : T2Space (ℕ → Bool) :=
  propLogic33 _ _ fact965 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact989 : T2Space ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact987 fact988 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact990 : TopologyByExample.KCSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ fact989 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := ((ℕ) × (ℕ → Bool))))
theorem fact991 : TopologyByExample.CoherentSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic1 _ _ fact990 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := ((ℕ) × (ℕ → Bool))))
theorem fact992 : ¬(Finite ℕ) :=
  have h1968 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1968
  (by
    let X := ℕ
    let h_infinite := h1968
    exact (Infinite.not_finite))
theorem fact993 : ¬(CompactSpace ℕ) :=
  propLogic5 _ _ _ fact972 fact992 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact994 : ¬(CompactSpace ((ℕ) × (ℕ → Bool))) :=
  have _h1970 : Nonempty ℕ := condition961
  have _h1971 : Nonempty (ℕ → Bool) := condition962
  propLogic29 _ _ _ fact993 («conditional_rule.product-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact995 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact996 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact997 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact998 : LocallyCompactSpace ℕ :=
  propLogic46 _ _ _ fact996 fact997 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact999 : PrespectralSpace ℕ :=
  propLogic40 _ _ _ fact995 fact998 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact1000 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact1001 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic33 _ _ fact1000 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact1002 : PrespectralSpace (ℕ → Bool) :=
  propLogic40 _ _ _ fact1001 fact980 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ → Bool)))
theorem fact1003 : PrespectralSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact999 fact1002 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1004 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic1 _ _ fact998 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact1005 : TopologyByExample.CoreCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ fact980 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ → Bool)))
theorem fact1006 : TopologyByExample.CoreCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact1004 fact1005 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1007 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
theorem fact1008 : ¬(Countable ((ℕ) × (ℕ → Bool))) :=
  have _h1996 : Nonempty ℕ := condition961
  have _h1997 : Nonempty (ℕ → Bool) := condition962
  propLogic34 _ _ _ fact1007 («conditional_rule.product-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1009 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact997 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact1010 : FirstCountableTopology ℕ :=
  propLogic1 _ _ fact1009 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact1011 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact1012 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact1011 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact1013 : FirstCountableTopology Bool :=
  propLogic1 _ _ fact1012 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact1014 : FirstCountableTopology (ℕ → Bool) :=
  propLogic33 _ _ fact1013 («conditional_rule.countable-power-first-countable» (X := (Bool)))
theorem fact1015 : FirstCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact1010 fact1014 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1016 : LocallyCompactSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact998 fact980 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1017 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact955 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact1018 : T0Space Bool :=
  propLogic0 _ _ fact1017 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact1019 : T0Space (ℕ → Bool) :=
  propLogic33 _ _ fact1018 («conditional_rule.countable-power-t0» (X := (Bool)))
theorem fact1020 : SecondCountableTopology (ℕ → Bool) :=
  propLogic33 _ _ fact1012 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact1021 : ¬(TopologicalSpace.NoetherianSpace (ℕ → Bool)) :=
  propLogic11 _ _ _ _ fact1019 fact1020 fact1007 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (ℕ → Bool)))
theorem fact1022 : ¬(TopologicalSpace.NoetherianSpace ((ℕ) × (ℕ → Bool))) :=
  have _h2024 : Nonempty ℕ := condition961
  have _h2025 : Nonempty (ℕ → Bool) := condition962
  propLogic34 _ _ _ fact1021 («conditional_rule.product-noetherian» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (ℕ → Bool)) :=
  propLogic7 _ _ _ fact968 fact960 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℕ → Bool)))
theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace ((ℕ) × (ℕ → Bool))) :=
  have _h2030 : Nonempty ℕ := condition961
  have _h2031 : Nonempty (ℕ → Bool) := condition962
  propLogic55 _ _ _ _ _ fact1023 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1025 : SecondCountableTopology ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact1009 fact1020 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1026 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact972 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact1027 : T0Space ℕ :=
  propLogic0 _ _ fact1026 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact1028 : AlexandrovDiscrete ℕ :=
  propLogic6 _ _ _ fact996 fact995 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact1029 : TopologyByExample.TDSpace ℕ :=
  propLogic46 _ _ _ fact1027 fact1028 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact1030 : TopologyByExample.TDSpace ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact1029 fact968 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1031 : T0Space ((ℕ) × (ℕ → Bool)) :=
  propLogic6 _ _ _ fact1027 fact1019 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (ℕ → Bool)))
theorem fact1032 : AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact167 fact788 (fun _ _ ↦ «conditional_rule.product-alexandrov.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1033 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1034 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1033 fact789 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1035 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1036 : Nonempty TopologyByExample.KhalimskyLine := by
  have h2056 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h2056
theorem fact1037 : BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h2057 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic61 _ _ _ _ _ _ _ fact1035 fact792 fact796 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1038 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1039 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1038 fact793 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1040 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2065 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2066 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic54 _ _ _ _ _ fact802 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1041 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2069 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2070 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact159 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1042 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1033 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1043 : PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1042 fact808 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1044 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact169 fact812 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1045 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact181 fact817 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1046 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact1047 : TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1046 fact794 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1048 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ fact159 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1049 : ¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2085 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2086 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact1048 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1050 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1051 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1050 fact822 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1052 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact1053 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ fact157 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1054 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic2 _ _ fact1053 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1055 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact1052 fact1054 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1056 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic66 _ _ _ fact1042 fact1055 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1057 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2101 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2102 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic57 _ _ _ fact1056 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1058 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact168 fact792 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1059 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2107 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2108 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact208 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1060 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic13 _ _ _ fact1039 fact1047 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1061 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact181 fact1050 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1062 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1061 fact830 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1063 : TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine :=
  propLogic10 _ _ _ fact230 fact231 (fun _ _ ↦ «conditional_rule.scattered-t0-implies-sober» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1064 : TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1063 fact795 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1065 : TopologyByExample.TDSpace TopologyByExample.KhalimskyLine :=
  propLogic46 _ _ _ fact231 fact167 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1066 : TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1065 fact836 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1067 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact231 fact835 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1068 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact1069 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic18 _ _ fact1068 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1070 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic25 _ _ _ fact1052 fact1069 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1071 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic41 _ _ _ fact230 fact1070 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1072 : ¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2133 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2134 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact1071 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1073 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact1074 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact1052 fact181 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1075 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic43 _ _ _ fact1074 fact1053 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1076 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic51 _ _ _ fact1073 fact1075 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1077 : ¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2143 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2144 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact1076 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1078 : TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine :=
  propLogic0 _ _ fact1063 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1079 : TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic6 _ _ _ fact1078 fact796 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1080 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h2151 : Nonempty TopologyByExample.KhalimskyLine := condition1036
  have _h2152 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition798
  propLogic29 _ _ _ fact1055 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact1081 : TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact277 fact175 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1082 : ¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2157 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h2158 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact188 («conditional_rule.product-d-space» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1083 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic1 _ _ fact292 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact1084 : TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact1083 fact747 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1085 : T0Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) :=
  propLogic6 _ _ _ fact324 fact234 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1086 : ¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) :=
  have _h2167 : Nonempty (TopologyByExample.LineWithOrigins Bool) := condition247
  have _h2168 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic34 _ _ _ fact749 («conditional_rule.product-t1» (X := (TopologyByExample.LineWithOrigins Bool)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1087 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact1088 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic2 _ _ fact1087 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact1089 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic2 _ _ fact1088 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1090 : Nonempty TopologyByExample.Telophase := by
  have h2175 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2175
theorem fact1091 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2176 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2177 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1089 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1092 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2180 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2181 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1088 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1093 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2184 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2185 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic67 _ _ _ _ _ _ _ fact755 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1094 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact1095 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact1096 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact1095 fact1089 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1097 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2192 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2193 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1096 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1098 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact1099 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2196 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2197 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic38 _ _ _ _ _ fact1098 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1100 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact1101 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1100 fact743 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1102 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2202 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2203 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1087 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1103 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact1104 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1103 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact1105 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1104 fact175 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1106 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact1107 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1106 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact1108 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact1109 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic41 _ _ _ fact1107 fact1108 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact1110 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2214 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2215 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1109 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1111 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2218 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2219 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact188 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1112 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact1113 : ¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2222 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2223 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact1112 («conditional_rule.product-finite» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1114 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact1115 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic1 _ _ fact1114 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact1116 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1115 fact767 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1117 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic7 _ _ _ fact151 fact1112 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1118 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2232 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2233 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic68 _ _ _ fact1117 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1119 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1103 fact174 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1120 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic18 _ _ fact1098 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2240 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2241 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic39 _ _ _ fact1120 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1122 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact1095 fact1089 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact1123 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2246 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2247 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic69 _ _ _ _ _ fact1122 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1124 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1114 fact774 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1125 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2252 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2253 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact777 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1126 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1095 fact747 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1127 : T0Space TopologyByExample.Telophase :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact1128 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic40 _ _ _ fact1127 fact234 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1129 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2262 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2263 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact749 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1130 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic18 _ _ fact749 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1131 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2268 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2269 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact1130 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1132 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2272 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2273 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic42 _ _ _ _ _ fact776 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1133 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic18 _ _ fact1130 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1134 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic45 _ _ _ fact234 fact1133 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1135 : ¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h2280 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2281 : Nonempty TopologyByExample.NatUpperSpace := condition137
  propLogic37 _ _ _ fact1134 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1136 : Nonempty ℚ := by
  have h2285 : Nonempty ℚ := inferInstance
  exact h2285
theorem fact1137 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2284 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2286 : Nonempty ℚ := condition1136
  propLogic60 _ _ _ _ _ fact1098 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1138 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact1139 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact1138 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1140 : ¬(CompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2291 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2292 : Nonempty ℚ := condition1136
  propLogic34 _ _ _ fact1139 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1141 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact1138 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact1142 : ¬(PrespectralSpace ℚ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (ℚ)))
theorem fact1143 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2299 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2300 : Nonempty ℚ := condition1136
  propLogic34 _ _ _ fact1142 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1144 : TopologyByExample.SoberSpace ℚ :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℚ)))
theorem fact1145 : ¬(TopologyByExample.CoreCompactSpace ℚ) :=
  propLogic26 _ _ _ fact1144 fact1141 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (ℚ)))
theorem fact1146 : ¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2307 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2308 : Nonempty ℚ := condition1136
  propLogic34 _ _ _ fact1145 («conditional_rule.product-core-compact» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1147 : ¬(Countable ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2311 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2312 : Nonempty ℚ := condition1136
  propLogic29 _ _ _ fact1109 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1148 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic1 _ _ fact1094 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact1149 : T1Space ℚ :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact1150 : TopologyByExample.DSpace ℚ :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℚ)))
theorem fact1151 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic6 _ _ _ fact1148 fact1150 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1152 : FirstCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic6 _ _ _ fact1115 fact33 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1153 : ¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2325 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2326 : Nonempty ℚ := condition1136
  propLogic70 _ _ _ fact1141 («conditional_rule.product-locally-compact-factors» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1154 : ¬(TopologicalSpace.NoetherianSpace ℚ) :=
  propLogic18 _ _ fact1139 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℚ)))
theorem fact1155 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (ℚ))) :=
  have _h2331 : Nonempty TopologyByExample.Telophase := condition1090
  have _h2332 : Nonempty ℚ := condition1136
  propLogic34 _ _ _ fact1154 («conditional_rule.product-noetherian» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1156 : SecondCountableTopology ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic6 _ _ _ fact1114 fact34 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1157 : T0Space ℚ :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact1158 : T0Space ((TopologyByExample.Telophase) × (ℚ)) :=
  propLogic6 _ _ _ fact1127 fact1157 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (ℚ)))
theorem fact1159 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact1160 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact1159 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact1161 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact1160 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact1162 : SigmaCompactSpace ℚ :=
  propLogic0 _ _ fact31 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℚ)))
theorem fact1163 : ¬(BaireSpace ℚ) :=
  propLogic71 _ _ _ _ _ fact1161 fact1162 fact52 fact1141 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-sigma-compact-t2-baire-implies-locally-compact» (X := (ℚ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1164 : Nonempty TopologyByExample.TwoLimitSequence := by
  have h2349 : Nonempty TopologyByExample.TwoLimitSequence := ⟨TopologyByExample.TwoLimitSequence.nat 0⟩
  exact h2349
theorem fact1165 : ¬(BaireSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2350 : Nonempty TopologyByExample.TwoLimitSequence := condition1164
  have _h2351 : Nonempty ℚ := condition1136
  propLogic59 _ _ _ _ _ _ _ fact1163 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1166 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact1167 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2354 : Nonempty TopologyByExample.TwoLimitSequence := condition1164
  have _h2355 : Nonempty ℚ := condition1136
  propLogic60 _ _ _ _ _ fact1166 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1168 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact1169 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact1170 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic40 _ _ _ fact1168 fact1169 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1171 : Countable ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1170 fact31 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1172 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact1173 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1174 : TopologyByExample.DSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1173 fact1150 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1175 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic18 _ _ fact1166 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1176 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2368 : Nonempty TopologyByExample.TwoLimitSequence := condition1164
  have _h2369 : Nonempty ℚ := condition1136
  propLogic57 _ _ _ fact1175 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1177 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact1178 : TopologyByExample.SoberSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1177 fact1144 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1179 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1180 : TopologyByExample.TDSpace ℚ :=
  propLogic1 _ _ fact1149 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℚ)))
theorem fact1181 : TopologyByExample.TDSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1179 fact1180 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1182 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1172 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1183 : T0Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1182 fact1157 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1184 : T1Space ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1172 fact1149 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1185 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact1186 : ¬(T2Space ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2386 : Nonempty TopologyByExample.TwoLimitSequence := condition1164
  have _h2387 : Nonempty ℚ := condition1136
  propLogic29 _ _ _ fact1185 («conditional_rule.product-t2» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1187 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1177 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1188 : TopologyByExample.KCSpace ℚ :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℚ)))
theorem fact1189 : TopologyByExample.WellFilteredSpace ℚ :=
  propLogic0 _ _ fact1188 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℚ)))
theorem fact1190 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoLimitSequence) × (ℚ)) :=
  propLogic6 _ _ _ fact1187 fact1189 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1191 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic18 _ _ fact1185 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1192 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic45 _ _ _ fact1182 fact1191 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1193 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoLimitSequence) × (ℚ))) :=
  have _h2402 : Nonempty TopologyByExample.TwoLimitSequence := condition1164
  have _h2403 : Nonempty ℚ := condition1136
  propLogic29 _ _ _ fact1192 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.TwoLimitSequence)) (Y := (ℚ)))
theorem fact1194 : ¬(AlexandrovDiscrete ℚ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (ℚ)))
theorem fact1195 : ¬(TopologyByExample.CSpace ℚ) :=
  propLogic2 _ _ fact1141 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (ℚ)))
theorem fact1196 : ¬(TopologyByExample.BSpace ℚ) :=
  propLogic2 _ _ fact1195 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℚ)))
theorem fact1197 : TopologyByExample.CoherentSpace ℚ :=
  propLogic1 _ _ fact1188 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℚ)))
theorem fact1198 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact1199 : ParacompactSpace ℚ :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (ℚ)))
theorem fact1200 : NormalSpace ℚ :=
  propLogic6 _ _ _ fact1199 fact52 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (ℚ)))
theorem fact1201 : R0Space ℚ :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (ℚ)))
theorem fact1202 : CompletelyRegularSpace ℚ :=
  propLogic6 _ _ _ fact1200 fact1201 (fun _ _ ↦ «conditional_rule.normal-r0-implies-completely-regular» (X := (ℚ)))
theorem fact1203 : ¬(Finite ℚ) :=
  propLogic18 _ _ fact1198 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace ℚ) :=
  propLogic7 _ _ _ fact1180 fact1194 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℚ)))
theorem fact1205 : ZeroDimensionalSpace ℚ :=
  propLogic8 _ _ _ fact31 fact1202 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact1206 : BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1207 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic12 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1208 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1169 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1209 : BaireSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic56 _ _ _ fact1207 fact1208 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1210 : BaireSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic72 _ _ _ fact1206 fact1209 («conditional_rule.sum-baire» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1211 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1044 fact176 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1212 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact166 fact1211 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1213 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact1212 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1214 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact1215 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic0 _ _ fact1214 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1216 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic1 _ _ fact1215 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1217 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ fact1216 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1218 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact1219 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic0 _ _ fact1218 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1220 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic1 _ _ fact1219 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1221 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic56 _ _ _ fact1217 fact1220 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1222 : TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic72 _ _ _ fact1213 fact1221 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1223 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1045 fact184 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1224 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact180 fact1223 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1225 : Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact1224 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1226 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact1227 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ fact1226 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1228 : Countable ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic56 _ _ _ fact1227 fact1170 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1229 : Countable ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic72 _ _ _ fact1225 fact1228 («conditional_rule.sum-countable» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1230 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact189 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1231 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic30 _ _ _ fact1230 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1232 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact1231 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1233 : ¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic39 _ _ _ fact1232 («conditional_rule.sum-d-space» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1234 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic27 _ _ _ fact130 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1235 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  propLogic31 _ _ fact1234 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1236 : ¬(TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic39 _ _ _ fact1235 («conditional_rule.sum-t-d» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1237 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1067 fact235 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1238 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic32 _ _ _ fact129 fact1237 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact1239 : T0Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic33 _ _ fact1238 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1240 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact1241 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic33 _ _ fact1240 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact1242 : T0Space ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)) :=
  propLogic56 _ _ _ fact1241 fact1182 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) (Y := (TopologyByExample.TwoLimitSequence)))
theorem fact1243 : T0Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))) :=
  propLogic72 _ _ _ fact1239 fact1242 («conditional_rule.sum-t0» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1244 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := by
  have h2499 : Nonempty TopologyByExample.NatTopScottSpace := condition201
  let : Nonempty TopologyByExample.NatTopScottSpace := h2499
  have h2498 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := inferInstance
  exact h2498
theorem fact1245 : ¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) :=
  have _h2500 : Nonempty ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) := condition1244
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))))
theorem fact1246 : ¬(T1Space ((TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) ⊕ ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence)))) :=
  propLogic39 _ _ _ fact1245 («conditional_rule.sum-t1» (X := (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))) (Y := ((TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) ⊕ (TopologyByExample.TwoLimitSequence))))
theorem fact1247 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact1248 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic26 _ _ _ fact676 fact1247 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1249 : ¬(AlexandrovDiscrete ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1248 («conditional_rule.sum-alexandrov» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1250 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact1251 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic2 _ _ fact1250 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1252 : ¬(TopologyByExample.BSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1251 («conditional_rule.sum-b-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1253 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact1254 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact367 fact1253 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1255 : ¬(TopologyByExample.CSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1250 («conditional_rule.sum-c-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1256 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact374 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1257 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact1258 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1257 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1259 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic0 _ _ fact1258 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1260 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1259 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1261 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact379 fact1260 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1262 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact380 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1263 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact373 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1264 : FirstCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact383 fact651 («conditional_rule.sum-first-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1265 : ¬(Finite TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_finite
theorem fact1266 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic7 _ _ _ fact1257 fact1265 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1267 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1266 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1268 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact378 fact1259 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1269 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact384 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1270 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact386 fact660 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1271 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic39 _ _ _ fact387 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1272 : ¬(TopologyByExample.TDSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1247 («conditional_rule.sum-t-d» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1273 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic72 _ _ _ fact389 fact676 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1274 : ¬(T1Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic18 _ _ fact1247 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1275 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1274 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1276 : ¬(T2Space TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic18 _ _ fact1274 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1277 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1276 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1278 : ¬(TotallySeparatedSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic18 _ _ fact1276 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1279 : ¬(ZeroDimensionalSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic45 _ _ _ fact676 fact1278 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1280 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic37 _ _ _ fact1279 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1281 : ¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1282 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact159 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1283 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1042 fact761 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1284 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact169 fact175 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1285 : ¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact188 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1286 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1048 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1287 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1050 fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1288 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1056 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1289 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact168 fact174 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1290 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1291 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic13 _ _ _ fact1038 fact1046 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact1292 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact1293 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1291 fact1292 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1294 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1061 fact774 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1295 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1296 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact231 fact234 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1297 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1071 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1298 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1076 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1299 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact776 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1300 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1301 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic39 _ _ _ fact131 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1302 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact163 fact1033 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1303 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact164 fact1038 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1304 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact148 fact149 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1305 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact159 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1306 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1307 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact1306 fact1042 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1308 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact166 fact169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1309 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact180 fact181 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1310 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact1048 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1311 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic8 _ _ _ fact180 fact164 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1312 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact1311 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1313 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact1312 fact1050 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1314 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact1056 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1315 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact165 fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1316 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact208 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1317 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact1311 fact1061 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1318 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic39 _ _ _ fact130 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1319 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) :=
  propLogic72 _ _ _ fact129 fact231 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1320 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact1071 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1321 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact1076 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1322 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) :=
  propLogic37 _ _ _ fact1055 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
theorem fact1323 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact131 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1324 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1325 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact163 fact1324 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1326 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1327 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic0 _ _ fact1324 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1328 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact164 fact1327 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1329 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact1330 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact148 fact1329 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1331 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic1 _ _ fact147 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1332 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1331 fact743 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1333 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1306 fact761 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1334 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact166 fact175 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1335 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact180 fact183 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1336 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact188 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1337 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1312 fact767 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1338 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic7 _ _ _ fact147 fact193 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1339 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1338 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1340 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact165 fact174 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1341 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact1342 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic13 _ _ _ fact164 fact1341 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1343 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1342 fact1292 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1344 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact1311 fact774 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1345 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1346 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact130 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1347 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic56 _ _ _ fact129 fact234 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1348 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic18 _ _ fact130 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1349 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1348 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1350 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic18 _ _ fact1348 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1351 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1350 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1352 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic34 _ _ _ fact776 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1353 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic18 _ _ fact1350 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1354 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic45 _ _ _ fact129 fact1353 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact1355 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact1354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact1356 : TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact1324 fact790 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1357 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact755 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1358 : TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact1327 fact801 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1359 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic30 _ _ _ fact803 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1360 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact743 fact806 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1361 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact761 fact809 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1362 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact175 fact813 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1363 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact188 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1364 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact767 fact823 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1365 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact174 fact827 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1366 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic30 _ _ _ fact829 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1367 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact774 fact831 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1368 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact777 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1369 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  propLogic32 _ _ _ fact234 fact838 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1370 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)))) :=
  propLogic27 _ _ _ fact776 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))))
theorem fact1371 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact1372 : PreconnectedSpace ℝ :=
  propLogic1 _ _ fact1371 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact1373 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact1374 : LocallyCompactSpace ℝ :=
  propLogic13 _ _ _ fact1372 fact1373 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact1375 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic1 _ _ fact1374 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact1376 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact1375 fact1375 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1377 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact648 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1378 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact1377 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1379 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact1378 fact172 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1380 : TopologyByExample.CoreCompactSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1376 fact1379 («conditional_rule.sum-core-compact» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1381 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact1382 : T2Space ℝ :=
  propLogic0 _ _ fact1381 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact1383 : T1Space ℝ :=
  propLogic1 _ _ fact1382 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact1384 : TopologyByExample.DSpace ℝ :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact1385 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact1384 fact1384 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1386 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact658 fact294 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1387 : TopologyByExample.DSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1385 fact1386 («conditional_rule.sum-d-space» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1388 : TopologyByExample.TDSpace ℝ :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact1389 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic73 _ _ fact1388 fact1388 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1390 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic46 _ _ _ fact675 fact648 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1391 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact1390 fact548 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1392 : TopologyByExample.TDSpace ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1389 fact1391 («conditional_rule.sum-t-d» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1393 : T0Space ℝ :=
  propLogic1 _ _ fact1383 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact1394 : T0Space (ℝ × ℝ) :=
  propLogic73 _ _ fact1393 fact1393 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact1395 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic40 _ _ _ fact675 fact233 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1396 : T0Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  propLogic32 _ _ _ fact1394 fact1395 («conditional_rule.sum-t0» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1397 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact1398 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact1399 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic18 _ _ fact1398 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1400 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic58 _ _ _ _ fact664 fact1397 fact1399 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1401 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h2789 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h2789
theorem fact1402 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h2790 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2791 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition136
  propLogic39 _ _ _ fact1400 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact1403 : ¬(T1Space ((ℝ × ℝ) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)))) :=
  propLogic30 _ _ _ fact1402 («conditional_rule.sum-t1» (X := (ℝ × ℝ)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))))
theorem fact1404 : ¬(AlexandrovDiscrete (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact741 («conditional_rule.sum-alexandrov» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1405 : ¬(TopologyByExample.BSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact138 («conditional_rule.sum-b-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1406 : ¬(TopologyByExample.CSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact143 («conditional_rule.sum-c-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1407 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2802 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2803 : Nonempty TopologyByExample.NatTopScottSpace := condition201
  propLogic38 _ _ _ _ _ fact638 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1408 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic39 _ _ _ fact1407 («conditional_rule.sum-coherent» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1409 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact1410 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic40 _ _ _ fact1409 fact1331 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1411 : CompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1410 fact744 («conditional_rule.sum-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1412 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic40 _ _ _ fact1378 fact166 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1413 : TopologyByExample.CoreCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1412 fact176 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1414 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic40 _ _ _ fact664 fact180 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1415 : Countable (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1414 fact184 («conditional_rule.sum-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1416 : ¬(TopologyByExample.DSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact189 («conditional_rule.sum-d-space» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1417 : ¬(Finite (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact745 («conditional_rule.sum-finite» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1418 : ¬(FirstCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact197 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1419 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic40 _ _ _ fact1377 fact165 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1420 : LocallyCompactSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1419 fact204 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1421 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic18 _ _ fact638 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2832 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2833 : Nonempty TopologyByExample.NatTopScottSpace := condition201
  propLogic39 _ _ _ fact1421 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1423 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic39 _ _ _ fact1422 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1424 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact213 («conditional_rule.sum-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1425 : ¬(SecondCountableTopology (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact218 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1426 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact224 («conditional_rule.sum-sober» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1427 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h2844 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2845 : Nonempty TopologyByExample.NatTopScottSpace := condition201
  propLogic37 _ _ _ fact130 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1428 : ¬(TopologyByExample.TDSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic39 _ _ _ fact1427 («conditional_rule.sum-t-d» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1429 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic40 _ _ _ fact675 fact129 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact1430 : T0Space (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic72 _ _ _ fact1429 fact235 («conditional_rule.sum-t0» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1431 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic37 _ _ _ fact241 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact1432 : ¬(Countable TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_countable
theorem fact1433 : ¬(AlexandrovDiscrete TopologyByExample.RealScottSpace) :=
  propLogic14 _ _ _ _ fact669 fact646 fact1432 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact1434 : ¬(AlexandrovDiscrete ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1433 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1435 : ¬(PrespectralSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_prespectralSpace
theorem fact1436 : ¬(TopologyByExample.BSpace TopologyByExample.RealScottSpace) :=
  propLogic2 _ _ fact1435 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.RealScottSpace)))
theorem fact1437 : ¬(TopologyByExample.BSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1436 («conditional_rule.sum-b-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1438 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
theorem fact1439 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1438 («conditional_rule.sum-baire» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1440 : ¬(TopologyByExample.CSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic34 _ _ _ fact1250 («conditional_rule.sum-c-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1441 : TopologyByExample.CoherentSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1442 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1257 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1443 : TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1441 fact1442 («conditional_rule.sum-coherent» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1444 : ¬(CompactSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_compactSpace
theorem fact1445 : ¬(CompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1444 («conditional_rule.sum-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1446 : ¬(PrespectralSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1435 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1447 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact1448 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic0 _ _ fact1447 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1449 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic1 _ _ fact1448 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact1450 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1449 fact1260 («conditional_rule.sum-core-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1451 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact643 («conditional_rule.sum-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1452 : FirstCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact647 fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1453 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1448 fact1259 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1454 : TopologyByExample.ScottTopologySpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact655 fact660 («conditional_rule.sum-scott» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1455 : SecondCountableTopology ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact646 fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1456 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact671 («conditional_rule.sum-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1457 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact1458 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact1457 («conditional_rule.sum-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1459 : T0Space ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact669 fact676 («conditional_rule.sum-t0» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1460 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact670 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1461 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1035 fact1253 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1462 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic1 _ _ fact674 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact1463 : TopologyByExample.CSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1464 : LocallyCompactSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1463 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1465 : TopologyByExample.DSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1466 : TopologyByExample.SoberSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic13 _ _ _ fact1463 fact1465 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1467 : TopologyByExample.WellFilteredSpace TopologyByExample.UnitIntervalScottSpace :=
  propLogic0 _ _ fact1466 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.UnitIntervalScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1468 : Nonempty TopologyByExample.UnitIntervalScottSpace := by
  have h2912 : Nonempty TopologyByExample.UnitIntervalScottSpace := inferInstance
  exact h2912
theorem fact1469 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  have _h2911 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2913 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1468
  propLogic61 _ _ _ _ _ _ _ fact1462 fact1464 fact1467 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1470 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact507 fact1469 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1471 : BaireSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1461 fact1470 («conditional_rule.sum-baire» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1472 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  have _h2920 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h2921 : Nonempty TopologyByExample.UnitIntervalScottSpace := condition1468
  propLogic60 _ _ _ _ _ fact638 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1473 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic37 _ _ _ fact1472 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1474 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1473 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1475 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact516 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1476 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1475 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1477 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1050 fact651 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1478 : SecondCountableTopology TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1479 : FirstCountableTopology TopologyByExample.UnitIntervalScottSpace :=
  propLogic1 _ _ fact1478 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1480 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact649 fact1479 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1481 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact518 fact1480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1482 : FirstCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1477 fact1481 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1483 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1291 fact660 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1484 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact657 fact1463 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1485 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact658 fact1465 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1486 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic13 _ _ _ fact1484 fact1485 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1487 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact520 fact1486 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1488 : TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1483 fact1487 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1489 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact1061 fact650 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1490 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact665 fact1478 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1491 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact521 fact1490 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1492 : SecondCountableTopology (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1489 fact1491 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1493 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact524 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1494 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1493 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1495 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic56 _ _ _ fact231 fact676 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1496 : T0Space TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1497 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact675 fact1496 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1498 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact522 fact1497 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1499 : T0Space (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic56 _ _ _ fact1495 fact1498 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1500 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact523 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1501 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic34 _ _ _ fact1500 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1502 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic39 _ _ _ fact1248 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1503 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic39 _ _ _ fact1251 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1504 : BaireSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instBaireSpace
theorem fact1505 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1253 fact1504 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1506 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic39 _ _ _ fact1250 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1507 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instNoetherianSpace
theorem fact1508 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1509 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1442 fact1508 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1510 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic1 _ _ fact1257 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact1511 : CompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1512 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1510 fact1511 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1513 : PrespectralSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact1507 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1514 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1258 fact1513 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1515 : AlexandrovDiscrete TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instAlexandrovDiscrete
theorem fact1516 : LocallyCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1517 : TopologyByExample.CoreCompactSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic1 _ _ fact1516 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1518 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1260 fact1517 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1519 : ¬(Countable TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_countable
theorem fact1520 : ¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1519 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1521 : ¬(TopologyByExample.DSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_dSpace
theorem fact1522 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1521 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1523 : ¬(Finite TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_finite
theorem fact1524 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1523 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1525 : FirstCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace :=
  propLogic0 _ _ fact1515 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1526 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact651 fact1525 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1527 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic7 _ _ _ fact1507 fact1523 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1528 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1527 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1529 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1259 fact1516 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1530 : TopologicalSpace.NoetherianSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact1257 fact1507 («conditional_rule.sum-noetherian» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1531 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instScottTopologySpace
theorem fact1532 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact660 fact1531 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1533 : T0Space TopologyByExample.OmegaOneTwoCopiesAlexSpace := TopologyByExample.OmegaOneTwoCopiesAlexSpace.instT0Space
theorem fact1534 : ¬(SecondCountableTopology TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic74 _ _ _ _ fact1533 fact1507 fact1519 (fun _ _ _ ↦ «conditional_rule.noetherian-second-countable-t0-implies-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1535 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1536 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic51 _ _ _ fact1533 fact1521 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1537 : ¬(TopologyByExample.SoberSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic2 _ _ fact1536 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1538 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1537 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1539 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic39 _ _ _ fact1247 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1540 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) :=
  propLogic72 _ _ _ fact676 fact1533 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1541 : ¬(T1Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) := TopologyByExample.OmegaOneTwoCopiesAlexSpace.not_t1Space
theorem fact1542 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1541 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1543 : ¬(T2Space TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic18 _ _ fact1541 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1544 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1543 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1545 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1546 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic18 _ _ fact1543 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1547 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneTwoCopiesAlexSpace) :=
  propLogic45 _ _ _ fact1533 fact1546 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
theorem fact1548 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.OmegaOneTwoCopiesAlexSpace))) :=
  propLogic37 _ _ _ fact1547 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition1549 : Nonempty (WithDiscreteTopology ℝ) := by
  have h3055 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h3055
  have h3056 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3055
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h3056
  have h3054 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h3055
    let h_infinite := h3056
    exact (inferInstance))
  exact h3054
theorem fact1550 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3053 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  have _h3057 : Nonempty (WithDiscreteTopology ℝ) := condition1549
  propLogic60 _ _ _ _ _ fact638 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1551 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic30 _ _ _ fact1550 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1552 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact649 fact383 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1553 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact651 fact1552 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1554 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact657 fact368 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1555 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact658 fact382 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1556 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact1554 fact1555 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1557 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact660 fact1556 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1558 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h3074 : Nonempty TopologyByExample.PosetTwoZeros := condition1401
  propLogic16 _ _ fact387 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1559 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic30 _ _ _ fact1558 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1560 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ _ fact675 fact389 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact1561 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic32 _ _ _ fact676 fact1560 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact1562 : BaireSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1504 fact1469 («conditional_rule.sum-baire» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1563 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic32 _ _ _ fact1253 fact1562 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1564 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic37 _ _ _ fact1472 («conditional_rule.sum-coherent» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1565 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic30 _ _ _ fact1564 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1566 : CompactSpace TopologyByExample.UnitIntervalScottSpace := inferInstance
theorem fact1567 : CompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)) :=
  propLogic6 _ _ _ fact1409 fact1566 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.UnitIntervalScottSpace)))
theorem fact1568 : CompactSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1511 fact1567 («conditional_rule.sum-compact» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1569 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic32 _ _ _ fact1510 fact1568 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1570 : ¬(TopologyByExample.DSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact1521 («conditional_rule.sum-d-space» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1571 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic30 _ _ _ fact1570 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1572 : FirstCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1525 fact1480 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1573 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic32 _ _ _ fact651 fact1572 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1574 : TopologyByExample.ScottTopologySpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1531 fact1486 («conditional_rule.sum-scott» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1575 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic32 _ _ _ fact660 fact1574 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1576 : ¬(SecondCountableTopology ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact1534 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1577 : ¬(SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic30 _ _ _ fact1576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1578 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact1537 («conditional_rule.sum-sober» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1579 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic30 _ _ _ fact1578 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1580 : T0Space ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))) :=
  propLogic72 _ _ _ fact1533 fact1497 («conditional_rule.sum-t0» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1581 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic32 _ _ _ fact676 fact1580 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
theorem fact1582 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))) :=
  propLogic39 _ _ _ fact1536 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OmegaOneTwoCopiesAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))
theorem fact1583 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace))))) :=
  propLogic30 _ _ _ fact1582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.OmegaOneTwoCopiesAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.UnitIntervalScottSpace)))))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared00
