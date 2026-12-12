/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.NonHausdorffDomainTheory.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.EitherOr
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClosedRayTopologies
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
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
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
Generated shared intermediate witness facts (shard 01).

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
namespace TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
open TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Core
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact2 : BaireSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
theorem fact3 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact4 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact5 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact6 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact7 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact6 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact8 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact9 : ¬(SecondCountableTopology TopologyByExample.ArensFort) :=
  propLogic5 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T0Space TopologyByExample.ArensFort :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact11 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic47 _ _ _ _ fact0 fact12 fact5 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact14 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact15 : TopologyByExample.BSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact16 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h21 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h21
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact17 : TopologyByExample.CSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact18 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact19 : TopologyByExample.CoherentSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact20 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h27 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h27
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact21 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact18 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact22 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact23 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact24 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact23 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact25 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h39 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h39
  have h40 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h39
    let h_countable_bounded := h40
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact26 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact27 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact26 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact28 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic13 _ _ _ fact24 fact27 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact29 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact30 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact31 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact25 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact32 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact33 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact34 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact33 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact35 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact36 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact37 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic44 _ _ _ fact36 fact32 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact38 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact39 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact40 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic31 _ _ _ fact36 fact14 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact41 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact32 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact42 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact43 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact44 : T1Space (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.t1Space))
theorem fact45 : ¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.HomeoGroups.cocountableReal_not_compactOpenHomeoGroup
theorem fact46 : ¬(DiscreteTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact47 : ¬(AlexandrovDiscrete (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic1 _ _ _ fact44 fact46 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact48 : TopologyByExample.AnticompactSpace (TopologyByExample.CocountableTopology ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.CocountableTopology.anticompactSpace))
theorem fact49 : TopologyByExample.DSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact50 : ¬(TopologyByExample.SoberSpace (TopologyByExample.CocountableTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cocountableReal_not_soberSpace
theorem fact51 : ¬(TopologyByExample.CSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic40 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact52 : ¬(TopologyByExample.BSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact53 : BaireSpace (TopologyByExample.CocountableTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cocountableReal_baireSpace
theorem fact54 : ¬(Finite (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact45 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact55 : ¬(CompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic62 _ _ _ fact48 fact54 (fun _ _ ↦ «conditional_rule.anticompact-compact-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact56 : ¬(WeaklyLocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic47 _ _ _ _ fact48 fact44 fact46 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact57 : ¬(LocallyCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact58 : ¬(PrespectralSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact59 : T0Space (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact60 : TopologyByExample.KCSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic11 _ _ _ fact48 fact44 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact61 : TopologyByExample.WellFilteredSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic2 _ _ fact60 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact62 : ¬(TopologyByExample.CoreCompactSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic71 _ _ _ _ fact59 fact61 fact50 (fun _ _ _ ↦ «conditional_rule.well-filtered-core-compact-t0-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact63 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.CocountableTopology ℝ)) :=
  have h101 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h101
  (by
    let X := ℝ
    let h_uncountable := h101
    exact (TopologyByExample.CocountableTopology.not_separableSpace))
theorem fact64 : ¬(Countable (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact65 : TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic11 _ _ _ fact48 fact44 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact66 : ¬(FrechetUrysohnSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact65 fact46 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact67 : ¬(FirstCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact68 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic36 _ _ _ fact60 fact54 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact69 : TopologyByExample.TDSpace (TopologyByExample.CocountableTopology ℝ) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact70 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic8 _ _ _ fact69 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact71 : ¬(SecondCountableTopology (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact72 : ¬(T2Space (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact73 : ¬(TotallySeparatedSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic5 _ _ fact72 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact74 : ¬(ZeroDimensionalSpace (TopologyByExample.CocountableTopology ℝ)) :=
  propLogic41 _ _ _ fact59 fact73 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CocountableTopology ℝ)))
theorem fact75 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h126 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h126
  (by
    let X := ℕ
    let h_infinite := h126
    exact (inferInstance))
theorem fact76 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h128 : Countable ℕ := inferInstance
  let : Countable ℕ := h128
  have h129 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h129
  (by
    let X := ℕ
    let h_countable := h128
    let h_infinite := h129
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact77 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic62 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact78 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact79 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact80 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact81 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact82 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact83 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic40 _ _ _ fact80 fact82 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact84 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact85 : Countable (CofiniteTopology ℕ) :=
  have h144 : Countable ℕ := inferInstance
  let : Countable ℕ := h144
  (by
    let X := ℕ
    let h_countable := h144
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h146 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h146
  (by
    let X := ℕ
    let h_infinite := h146
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact87 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic63 _ _ _ _ fact85 fact79 fact86 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition88 : Nonempty (CofiniteTopology ℕ) := by
  have h149 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h149
  have h148 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h149
    exact (inferInstance))
  exact h148
theorem fact89 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h150 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact90 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact91 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact92 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact93 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact90 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact94 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h161 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h161
  (by
    let X := ℕ
    let h_infinite := h161
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact95 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact94 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact96 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact76 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact97 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic40 _ _ _ fact95 fact96 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact98 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact97 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact99 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact100 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact99 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact101 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact102 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact103 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact101 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact104 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic5 _ _ fact102 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact105 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact106 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h179 : Countable ℕ := inferInstance
  let : Countable ℕ := h179
  (by
    let X := ℕ
    let h_countable := h179
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact107 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact106 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact108 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact109 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact110 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic8 _ _ _ fact109 fact78 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact111 : T0Space (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact112 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h190 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h190
  (by
    let X := ℕ
    let h_infinite := h190
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact113 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic34 _ _ _ fact75 fact103 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact114 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h194 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic64 _ _ _ _ _ _ fact92 fact106 fact79 fact86 fact101 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact115 : ¬(FirstCountableTopology (CofiniteTopology ℝ)) :=
  have h198 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h199 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h198
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h199
  (by
    let X := ℝ
    let h_continuum := h198
    let h_uncountable := h199
    exact (TopologyByExample.CofiniteTopology.not_firstCountableTopology))
theorem fact116 : ¬(AlexandrovDiscrete (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact117 : T1Space (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact118 : TopologyByExample.DSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℝ)))
theorem fact119 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_not_wellFilteredSpace
theorem fact120 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact121 : ¬(TopologyByExample.CSpace (CofiniteTopology ℝ)) :=
  propLogic40 _ _ _ fact118 fact120 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℝ)))
theorem fact122 : ¬(TopologyByExample.BSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℝ)))
theorem fact123 : BaireSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_baireSpace
theorem fact124 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℝ) := TopologyByExample.DomainTheorySeedValues.cofiniteReal_noetherianSpace
theorem fact125 : TopologyByExample.CoherentSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℝ)))
theorem fact126 : CompactSpace (CofiniteTopology ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact127 : PrespectralSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℝ)))
theorem fact128 : LocallyCompactSpace (CofiniteTopology ℝ) :=
  propLogic2 _ _ fact127 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℝ)))
theorem fact129 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact128 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℝ)))
theorem fact130 : ¬ IsMeagre (Set.univ : Set (CofiniteTopology ℝ)) :=
  have h221 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h222 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h221
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h222
  (by
    let X := ℝ
    let h_continuum := h221
    let h_uncountable := h222
    exact (TopologyByExample.CofiniteTopology.not_isMeagre_univ))
theorem fact131 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℝ)) :=
  have h224 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h225 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h224
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h225
  have h226 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h224
    let h_uncountable := h225
    exact (inferInstance))
  let : Infinite ℝ := h226
  (by
    let X := ℝ
    let h_continuum := h224
    let h_uncountable := h225
    let h_infinite := h226
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact132 : ¬(Countable (CofiniteTopology ℝ)) :=
  propLogic65 _ _ _ _ fact117 fact130 fact131 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℝ)) (h3 := h3))
theorem fact133 : ¬(SecondCountableTopology (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact115 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℝ)))
theorem fact134 : ¬(Finite (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (CofiniteTopology ℝ)))
theorem fact135 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℝ)) :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℝ)))
theorem fact136 : TopologyByExample.TDSpace (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℝ)))
theorem fact137 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℝ)) :=
  propLogic8 _ _ _ fact136 fact116 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℝ)))
theorem fact138 : T0Space (CofiniteTopology ℝ) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℝ)))
theorem fact139 : ¬(T2Space (CofiniteTopology ℝ)) :=
  have h241 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h242 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h241
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h242
  have h243 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    exact (inferInstance))
  let : Infinite ℝ := h243
  (by
    let X := ℝ
    let h_continuum := h241
    let h_uncountable := h242
    let h_infinite := h243
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact140 : ¬(TotallySeparatedSpace (CofiniteTopology ℝ)) :=
  propLogic5 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (CofiniteTopology ℝ)))
theorem fact141 : ¬(ZeroDimensionalSpace (CofiniteTopology ℝ)) :=
  propLogic41 _ _ _ fact138 fact140 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (CofiniteTopology ℝ)))
theorem fact142 : AlexandrovDiscrete (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact143 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact144 : Finite Bool :=
  have h255 : Finite Bool := inferInstance
  let : Finite Bool := h255
  (by
    let X := Bool
    let h_finite := h255
    exact (inferInstance))
theorem fact145 : AlexandrovDiscrete Bool :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact146 : TopologyByExample.BSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Bool)))
theorem fact147 : TopologyByExample.BSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact143 fact146 («conditional_rule.sum-b-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact148 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  have h263 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h263
  have h264 : Nontrivial (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h263
    exact (TopologyByExample.nontrivial_of_uncountable X))
  let : Nontrivial (WithDiscreteTopology ℝ) := h264
  have h265 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h263
    let h_nontrivial := h264
    exact (inferInstance))
  let : Nonempty (WithDiscreteTopology ℝ) := h265
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h263
    let h_nontrivial := h264
    let h_nonempty := h265
    exact (inferInstance))
theorem fact149 : TopologyByExample.ScatteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact150 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact149 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact151 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact153 : BaireSpace Bool :=
  propLogic4 _ _ fact152 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (Bool)))
theorem fact154 : BaireSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact150 fact153 («conditional_rule.sum-baire» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact155 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact156 : TopologyByExample.CSpace Bool :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (Bool)))
theorem fact157 : TopologyByExample.CSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact155 fact156 («conditional_rule.sum-c-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact158 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_coherentSpace
theorem fact159 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact160 : CompactSpace Bool :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact161 : CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact159 fact160 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact162 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact143 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact163 : TopologicalSpace.NoetherianSpace Bool :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (Bool)))
theorem fact164 : PrespectralSpace Bool :=
  propLogic4 _ _ fact163 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Bool)))
theorem fact165 : PrespectralSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact162 fact164 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact166 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact167 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact168 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact145 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact169 : TopologyByExample.CoreCompactSpace Bool :=
  propLogic4 _ _ fact168 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Bool)))
theorem fact170 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact167 fact169 («conditional_rule.sum-core-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact171 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  have h305 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h305
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h305
    exact (not_countable))
theorem fact172 : ¬(Countable (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact171 («conditional_rule.sum-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact173 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) := TopologyByExample.DomainTheorySeedValues.eitherOr_dSpace
theorem fact174 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) := TopologyByExample.DomainTheorySeedValues.eitherOr_not_noetherianSpace
theorem fact175 : ¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)))
theorem fact176 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact142 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact177 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact178 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact179 : FirstCountableTopology Bool :=
  propLogic4 _ _ fact178 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact180 : FirstCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact176 fact179 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact181 : ¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic33 _ _ fact148 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact182 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic34 _ _ _ fact142 fact181 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact183 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact182 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact184 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact185 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact184 («conditional_rule.sum-kc-space» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact186 : LocallyCompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact166 fact168 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact187 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_dSpace
theorem fact188 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact155 fact187 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact189 : TopologyByExample.ScottTopologySpace Bool :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Bool)))
theorem fact190 : TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact188 fact189 («conditional_rule.sum-scott» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact191 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic36 _ _ _ fact149 fact171 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact192 : ¬(SecondCountableTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact191 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact193 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact155 fact187 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact194 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact195 : T2Space Bool :=
  propLogic2 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact196 : TopologyByExample.SoberSpace Bool :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (Bool)))
theorem fact197 : TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact193 fact196 («conditional_rule.sum-sober» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact198 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact187 (fun _ ↦ «conditional_rule.d-space-implies-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact199 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic31 _ _ _ fact198 fact142 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact200 : TopologyByExample.ScatteredSpace Bool :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact201 : T0Space Bool :=
  propLogic2 _ _ fact200 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact202 : TopologyByExample.TDSpace Bool :=
  propLogic31 _ _ _ fact201 fact145 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Bool)))
theorem fact203 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact199 fact202 («conditional_rule.sum-t-d» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact204 : T0Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact198 fact201 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact205 : ¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact206 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic37 _ _ _ _ _ fact159 fact149 fact176 fact171 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-scattered-first-countable-implies-countable» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact207 : ¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact206 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact208 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact209 : TopologyByExample.KCSpace Bool :=
  propLogic4 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Bool)))
theorem fact210 : TopologyByExample.WellFilteredSpace Bool :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Bool)))
theorem fact211 : TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool) :=
  propLogic72 _ _ _ fact208 fact210 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact212 : TopologyByExample.UltraconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact213 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact212 (fun _ ↦ «conditional_rule.ultraconnected-implies-strongly-connected» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) := TopologyByExample.DomainTheorySeedValues.excludedPointUncountable_not_noetherianSpace
theorem fact215 : ¬(IndiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact216 : ¬(CompletelyRegularSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic13 _ _ _ fact213 fact215 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact217 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) :=
  propLogic5 _ _ fact216 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))))
theorem fact218 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ) ⊕ Bool)) :=
  propLogic73 _ _ _ fact217 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) (Y := (Bool)))
theorem fact219 : T0Space TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instT0Space
theorem fact220 : SecondCountableTopology TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instSecondCountableTopology
theorem fact221 : ¬(Countable TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_countable
theorem fact222 : ¬(AlexandrovDiscrete TopologyByExample.HofmannLawsonSpace) :=
  propLogic58 _ _ _ _ fact219 fact220 fact221 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact223 : ¬(LocallyCompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_locallyCompactSpace
theorem fact224 : ¬(TopologyByExample.CSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact225 : ¬(TopologyByExample.BSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact226 : ¬(BaireSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_baireSpace
theorem fact227 : TopologyByExample.CoherentSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoherentSpace
theorem fact228 : ¬(CompactSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_compactSpace
theorem fact229 : ¬(PrespectralSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact223 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact230 : TopologyByExample.CoreCompactSpace TopologyByExample.HofmannLawsonSpace := TopologyByExample.HofmannLawsonSpace.instCoreCompactSpace
theorem fact231 : ¬(TopologyByExample.DSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_dSpace
theorem fact232 : ¬(Finite TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact233 : FirstCountableTopology TopologyByExample.HofmannLawsonSpace :=
  propLogic4 _ _ fact220 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact234 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic44 _ _ _ fact219 fact231 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact235 : ¬(TopologyByExample.KCSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact236 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact228 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact237 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_scottTopologySpace
theorem fact238 : ¬(TopologyByExample.SoberSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic41 _ _ _ fact230 fact223 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact239 : ¬(TopologyByExample.TDSpace TopologyByExample.HofmannLawsonSpace) := TopologyByExample.HofmannLawsonSpace.not_tdSpace
theorem fact240 : ¬(T1Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact231 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact241 : ¬(T2Space TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact240 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact242 : ¬(TotallySeparatedSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic5 _ _ fact241 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact243 : ¬(ZeroDimensionalSpace TopologyByExample.HofmannLawsonSpace) :=
  propLogic41 _ _ _ fact219 fact242 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.HofmannLawsonSpace)))
theorem fact244 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact245 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact244 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact246 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact247 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact248 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact249 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic44 _ _ _ fact247 fact248 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact250 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact251 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact252 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact251 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact253 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
theorem fact254 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact255 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact256 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact257 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact258 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact259 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact250 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact260 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact261 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
theorem fact262 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact263 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic13 _ _ _ fact262 fact250 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact264 : T1Space TopologyByExample.KTopology :=
  propLogic4 _ _ fact247 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact265 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact266 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic40 _ _ _ fact264 fact265 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact267 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact268 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h452 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h451 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic53 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact261 fact244 h452
  exact h451
theorem fact269 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic1 _ _ _ fact264 fact268 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact270 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact271 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic4 _ _ fact270 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact272 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact258 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact273 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact274 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic8 _ _ _ fact273 fact246 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact275 : T0Space TopologyByExample.KTopology :=
  propLogic4 _ _ fact264 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact276 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic2 _ _ fact254 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
theorem fact277 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic5 _ _ fact260 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
theorem fact278 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact279 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact280 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic13 _ _ _ fact278 fact279 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact281 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact282 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact283 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact284 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact285 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic35 _ _ _ fact282 fact284 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact286 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact285 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact287 : BaireSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ _ fact283 fact286 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact288 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact289 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact290 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact288 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact291 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic2 _ _ fact281 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact292 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact283 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact293 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact294 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact295 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic9 _ _ _ fact293 fact282 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact296 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact295 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact297 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic8 _ _ _ fact288 fact294 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact298 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic35 _ _ _ fact282 fact284 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact299 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact279 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact300 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact299 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact301 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic5 _ _ fact300 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact302 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic41 _ _ _ fact278 fact301 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact303 : ¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact78 («conditional_rule.open-extension-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact304 : ¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact84 («conditional_rule.open-extension-b-space» (X := (CofiniteTopology ℕ)))
theorem fact305 : ¬(BaireSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact89 («conditional_rule.open-extension-baire» (X := (CofiniteTopology ℕ)))
theorem fact306 : ¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact83 («conditional_rule.open-extension-c-space» (X := (CofiniteTopology ℕ)))
theorem fact307 : TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact91 («conditional_rule.open-extension-coherent» (X := (CofiniteTopology ℕ)))
theorem fact308 : PrespectralSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact93 («conditional_rule.open-extension-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact309 : TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact100 («conditional_rule.open-extension-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact310 : Countable (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact85 («conditional_rule.open-extension-countable» (X := (CofiniteTopology ℕ)))
theorem fact311 : TopologyByExample.DSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact80 («conditional_rule.open-extension-d-space» (X := (CofiniteTopology ℕ)))
theorem fact312 : ¬(Finite (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact105 («conditional_rule.open-extension-finite» (X := (CofiniteTopology ℕ)))
theorem fact313 : FirstCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact107 («conditional_rule.open-extension-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact314 : ¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h527 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic28 _ («conditional_rule.open-extension-not-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact315 : LocallyCompactSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact99 («conditional_rule.open-extension-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact316 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact110 («conditional_rule.open-extension-scott» (X := (CofiniteTopology ℕ)))
theorem fact317 : SecondCountableTopology (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact106 («conditional_rule.open-extension-second-countable» (X := (CofiniteTopology ℕ)))
theorem fact318 : ¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact82 («conditional_rule.open-extension-sober» (X := (CofiniteTopology ℕ)))
theorem fact319 : TopologyByExample.TDSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact109 («conditional_rule.open-extension-t-d» (X := (CofiniteTopology ℕ)))
theorem fact320 : T0Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ)) :=
  propLogic25 _ _ fact111 («conditional_rule.open-extension-t0» (X := (CofiniteTopology ℕ)))
theorem fact321 : ¬(T1Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h542 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic28 _ («conditional_rule.open-extension-not-t1» (X := (CofiniteTopology ℕ)))
theorem fact322 : ¬(T2Space (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h545 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic28 _ («conditional_rule.open-extension-not-t2» (X := (CofiniteTopology ℕ)))
theorem fact323 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  propLogic19 _ _ fact81 («conditional_rule.open-extension-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact324 : ¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) :=
  have _h550 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic28 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (CofiniteTopology ℕ)))
theorem fact325 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact326 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact327 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact328 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact327 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact329 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact330 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact331 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact332 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact333 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact334 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact335 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact334 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact336 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact337 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact338 : ¬(Finite TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_finite
theorem fact339 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact325 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact340 : PreirreducibleSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.preirreducibleSpace
theorem fact341 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact330 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact342 : LocallyConnectedSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact340 (fun _ ↦ «conditional_rule.open-sets-meet-locally-connected» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact343 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact330 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact344 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact345 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact333 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact346 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic35 _ _ _ fact329 fact337 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact347 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic35 _ _ _ fact336 fact339 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact348 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic35 _ _ _ fact329 fact337 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact349 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact327 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact350 : TopologyByExample.TDSpace TopologyByExample.PosetTwoZeros :=
  propLogic31 _ _ _ fact349 fact325 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact351 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic74 _ _ _ _ fact336 fact344 fact345 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact352 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic5 _ _ fact341 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact353 : TopologyByExample.WellFilteredSpace TopologyByExample.PosetTwoZeros :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact354 : ¬(ZeroDimensionalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic34 _ _ _ fact342 fact345 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact355 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact356 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact357 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact356 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact358 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ _ fact355 fact357 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition359 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h597 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h597
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition360 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h599 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h599
theorem fact361 : ¬(AlexandrovDiscrete ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h598 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h600 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic16 _ _ _ fact358 («conditional_rule.product-alexandrov» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact362 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact363 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact362 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact364 : ¬(TopologyByExample.BSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h605 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h606 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic16 _ _ _ fact363 («conditional_rule.product-b-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact365 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact366 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact365 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact367 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact368 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic2 _ _ fact367 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact369 : BaireSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ _ fact366 fact368 (fun _ _ ↦ «conditional_rule.locally-compact-well-filtered-implies-baire» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact370 : BaireSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  have _h615 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h616 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic60 _ _ _ _ _ _ _ fact369 fact283 fact286 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact371 : ¬(TopologyByExample.CSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h619 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h620 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic16 _ _ _ fact362 («conditional_rule.product-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact372 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact373 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h623 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h624 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic75 _ _ _ _ _ fact372 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact374 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact375 : CompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact374 fact290 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact376 : PrespectralSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact365 fact291 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact377 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact366 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact378 : TopologyByExample.CoreCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact377 fact292 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact379 : TopologyByExample.DSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact380 : TopologyByExample.DSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact379 fact284 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact381 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact382 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact381 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact383 : FirstCountableTopology ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact382 fact296 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact384 : LocallyCompactSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact366 fact283 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact385 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact386 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h645 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h646 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic29 _ _ _ _ _ fact385 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact387 : TopologyByExample.SoberSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact367 fact285 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact388 : ¬(TopologyByExample.TDSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))) :=
  have _h651 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  have _h652 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic26 _ _ _ fact279 («conditional_rule.product-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact389 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact355 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact390 : T0Space ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic3 _ _ _ fact389 fact278 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.CantorTwoOriginsSpace)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact391 : TopologyByExample.WellFilteredSpace ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic2 _ _ fact387 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatTopScottSpace))))
theorem fact392 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h662 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h663 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h662
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h662
    let h_countable_bounded := h663
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact393 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact394 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact395 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact396 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact397 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact398 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic35 _ _ _ fact396 fact397 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact399 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact398 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition400 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h675 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h676 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h675
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h676
  have h674 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h675
    let h_nonempty := h676
    exact (inferInstance))
  exact h674
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition401 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h678 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h678
theorem fact402 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h677 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h679 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic60 _ _ _ _ _ _ _ fact392 fact394 fact399 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact403 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact404 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h682 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h683 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic21 _ _ _ _ _ fact403 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact405 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h687 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h687
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact406 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact407 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact405 fact406 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact408 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact409 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact410 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h694 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h694
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h694
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact411 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic76 _ _ _ _ fact408 fact409 fact410 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact412 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact413 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact411 fact412 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact414 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact415 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h698 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h699 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact414 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact416 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact410 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact417 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact393 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact418 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact416 fact417 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact419 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic44 _ _ _ fact408 fact414 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact420 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact421 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h712 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h713 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic61 _ _ _ fact420 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact422 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic35 _ _ _ fact412 fact417 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact423 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact410 fact422 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact424 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact419 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact425 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h722 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h723 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact424 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact426 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic31 _ _ _ fact408 fact409 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact427 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact428 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic31 _ _ _ fact427 fact393 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact429 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact426 fact428 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact430 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact408 fact427 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact431 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact414 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact432 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h736 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact431 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact433 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact431 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact434 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h742 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h743 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact433 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact435 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h746 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic29 _ _ _ _ _ fact419 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact436 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact437 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact436 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact438 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact439 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact438 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact440 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic34 _ _ _ fact437 fact439 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact441 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact440 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact442 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact441 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact443 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h761 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition400
  have _h762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact442 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact444 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact445 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact444 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition446 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h768 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h769 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h768
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h769
  have h767 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h768
    let h_nonempty := h769
    exact (inferInstance))
  exact h767
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition447 : Nonempty TopologyByExample.SpecRealSpace := by
  have h771 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h771
theorem fact448 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h770 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h772 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact445 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact449 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact450 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact449 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact451 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h777 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h778 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact450 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact452 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact453 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact454 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact453 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact455 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact456 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact457 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h787 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h788 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic60 _ _ _ _ _ _ _ fact16 fact454 fact456 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact458 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h791 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h792 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact449 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact459 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact18 fact452 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact460 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact459 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact461 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact462 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact20 fact461 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact463 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact21 fact453 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact464 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact454 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact465 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact30 fact464 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact466 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h809 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h810 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact31 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact467 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h813 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h814 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact32 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact468 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h817 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h818 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact34 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact469 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h821 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  propLogic27 _ _ fact444 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact470 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h824 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h825 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic61 _ _ _ fact38 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact471 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact29 fact454 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact472 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h830 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h831 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic29 _ _ _ _ _ fact33 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact473 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h834 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic27 _ _ fact26 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact474 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h837 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h838 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact39 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact475 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact476 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h841 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h842 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact475 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact477 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact478 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact36 fact477 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact479 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h847 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h848 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact41 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact480 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h851 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h852 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact42 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact481 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h855 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h856 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic29 _ _ _ _ _ fact37 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact482 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h859 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition446
  have _h860 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact43 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact483 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h863 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h864 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact78 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact484 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h867 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h868 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact84 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact485 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h871 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h872 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic59 _ _ _ _ _ _ _ fact89 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact486 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h875 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h876 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact83 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact487 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact90 fact452 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact488 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact487 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact489 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact92 fact461 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact490 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact93 fact453 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact491 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact100 fact464 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact492 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact493 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h889 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h890 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact492 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact494 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ _ fact477 fact456 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact495 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact80 fact494 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact496 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h897 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h898 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact105 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact497 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h901 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic27 _ _ fact444 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact498 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h904 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h905 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic61 _ _ _ fact108 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact499 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact99 fact454 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact500 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h910 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h911 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic29 _ _ _ _ _ fact110 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact501 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact444 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact502 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h916 : Nonempty (CofiniteTopology ℕ) := condition88
  propLogic27 _ _ fact501 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact503 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h919 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h920 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact82 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact504 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h923 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h924 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact475 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact505 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact111 fact477 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact506 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact475 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact507 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h931 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h932 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact506 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact508 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h935 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h936 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact112 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact509 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h939 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h940 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic29 _ _ _ _ _ fact81 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact510 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h943 : Nonempty (CofiniteTopology ℕ) := condition88
  have _h944 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact114 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition511 : Nonempty (CofiniteTopology ℝ) := by
  have h948 : 𝔠 ≤ #ℝ := TopologyByExample.CofiniteReal.continuum_le
  have h949 : Uncountable ℝ := (by
    let X := ℝ
    let h_continuum := h948
    exact (TopologyByExample.CofiniteTopology.uncountable_of_continuum_le h_continuum))
  let : Uncountable ℝ := h949
  have h950 : Infinite ℝ := (by
    let X := ℝ
    let h_continuum := h948
    let h_uncountable := h949
    exact (inferInstance))
  let : Infinite ℝ := h950
  have h947 : Nonempty (CofiniteTopology ℝ) := (by
    let X := ℝ
    let h_continuum := h948
    let h_uncountable := h949
    let h_infinite := h950
    exact (inferInstance))
  exact h947
theorem fact512 : BaireSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h951 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h952 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic60 _ _ _ _ _ _ _ fact123 fact394 fact399 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact513 : ¬(TopologyByExample.CoherentSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h955 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic21 _ _ _ _ _ fact403 («conditional_rule.product-coherent-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact514 : CompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact126 fact406 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact515 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic2 _ _ fact395 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact516 : PrespectralSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact127 fact515 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact517 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact394 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact518 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact129 fact517 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact519 : ¬(Countable ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h969 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h970 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact132 («conditional_rule.product-countable» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact520 : TopologyByExample.DSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact118 fact397 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact521 : ¬(FirstCountableTopology ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h975 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic27 _ _ fact115 («conditional_rule.product-first-countable-first-factor» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact522 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h978 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h979 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic61 _ _ _ fact135 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact523 : LocallyCompactSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact128 fact394 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact524 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h984 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h985 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact120 («conditional_rule.product-sober» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact525 : TopologyByExample.TDSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact136 fact428 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact526 : T0Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact138 fact427 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact527 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact528 : ¬(T1Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h992 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h993 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic26 _ _ _ fact527 («conditional_rule.product-t1» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact529 : ¬(T2Space ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h996 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h997 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact139 («conditional_rule.product-t2» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact530 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1000 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h1001 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic29 _ _ _ _ _ fact119 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact531 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℝ) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1004 : Nonempty (CofiniteTopology ℝ) := condition511
  have _h1005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact141 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℝ)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition532 : Nonempty TopologyByExample.NatUpperSpace := by
  have h1008 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h1008
theorem fact533 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1009 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1010 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact445 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact534 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1013 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1014 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact450 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact535 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact536 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1017 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1018 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic59 _ _ _ _ _ _ _ fact535 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact537 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1021 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1022 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact449 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact538 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact539 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact538 fact452 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact540 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic4 _ _ fact539 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact541 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact542 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact541 fact461 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact543 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact544 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact543 fact453 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact545 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact546 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact545 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact547 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact546 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact548 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact547 fact464 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact549 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1043 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1044 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact492 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact550 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact551 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1047 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1048 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact550 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact552 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact553 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1051 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1052 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact552 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact554 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1055 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic27 _ _ fact444 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact555 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic8 _ _ _ fact538 fact552 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact556 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1060 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1061 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic61 _ _ _ fact555 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact557 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact546 fact454 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact558 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact559 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1066 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1067 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic77 _ _ _ _ _ fact558 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact560 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1070 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic27 _ _ fact501 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact561 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact562 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic44 _ _ _ fact561 fact550 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact563 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact562 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact564 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1077 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1078 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact563 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact565 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1081 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1082 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic26 _ _ _ fact475 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact566 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ _ fact561 fact477 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact567 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact568 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1087 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1088 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact567 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact569 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic5 _ _ fact567 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact570 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1093 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1094 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact569 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact571 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1097 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1098 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic29 _ _ _ _ _ fact562 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact572 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic5 _ _ fact569 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact573 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic41 _ _ _ fact561 fact572 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact574 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1105 : Nonempty TopologyByExample.NatUpperSpace := condition532
  have _h1106 : Nonempty TopologyByExample.SpecRealSpace := condition447
  propLogic16 _ _ _ fact573 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact575 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact576 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact575 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition577 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1111 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1111
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition578 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h1113 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h1113
theorem fact579 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1112 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1114 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact576 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact580 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact581 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact580 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact582 : ¬(TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1119 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1120 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact581 («conditional_rule.product-b-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact583 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact584 : ¬(BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1123 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1124 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic67 _ _ _ _ _ _ _ fact583 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact585 : ¬(TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1127 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1128 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact580 («conditional_rule.product-c-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact586 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1131 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1132 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic68 _ _ _ _ _ fact330 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact587 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact588 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact332 fact587 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact589 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic2 _ _ fact587 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact590 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact589 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact591 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact335 fact590 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact592 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact593 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact336 fact592 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact594 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact595 : TopologyByExample.DSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact594 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact596 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact337 fact595 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact597 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact598 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1149 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1150 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact597 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact599 : ¬(FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1153 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  propLogic27 _ _ fact575 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact600 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact601 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact602 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1158 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1159 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic78 _ _ _ fact601 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact603 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact334 fact589 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact604 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1164 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1165 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic22 _ _ _ fact343 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact605 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact606 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1168 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1169 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic70 _ _ _ _ _ fact605 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact607 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact575 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact608 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1174 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  propLogic27 _ _ fact607 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact609 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact600 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact610 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1179 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1180 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact609 («conditional_rule.product-sober» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact611 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact594 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact612 : TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact350 fact611 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact613 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact594 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact614 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat)) :=
  propLogic32 _ _ _ fact349 fact613 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact615 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1191 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1192 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic22 _ _ _ fact351 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact616 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact617 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact616 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact618 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact583 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact619 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic74 _ _ _ _ fact617 fact592 fact618 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact620 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1201 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1202 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact619 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact621 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1205 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1206 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic70 _ _ _ _ _ fact600 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact622 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic5 _ _ fact619 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact623 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic41 _ _ _ fact613 fact622 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact624 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.AlmostDisjointNoetherianNat))) :=
  have _h1213 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1214 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  propLogic17 _ _ _ fact623 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact625 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact626 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact627 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact628 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact626 fact627 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact629 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact628 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact630 : TopologyByExample.BSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact326 fact629 (fun _ _ ↦ «conditional_rule.product-b-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact631 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact632 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact631 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact633 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact634 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ _ fact632 fact633 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact635 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact631 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact636 : TopologyByExample.KCSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (WithDiscreteTopology ℝ)))
theorem fact637 : TopologyByExample.WellFilteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact636 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition638 : Nonempty (WithDiscreteTopology ℝ) := by
  have h1244 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1244
  have h1245 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1244
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1245
  have h1243 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1244
    let h_infinite := h1245
    exact (inferInstance))
  exact h1243
theorem fact639 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  have _h1242 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1246 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic60 _ _ _ _ _ _ _ fact328 fact634 fact637 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact640 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact629 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact641 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact329 fact640 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact642 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1253 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1254 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic75 _ _ _ _ _ fact330 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact643 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1259 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1259
  have h1260 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1259
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1260
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1259
    let h_infinite := h1260
    exact (Infinite.not_finite))
theorem fact644 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ _ fact625 fact643 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact645 : ¬(CompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1262 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1263 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic26 _ _ _ fact644 («conditional_rule.product-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact646 : PrespectralSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact629 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (WithDiscreteTopology ℝ)))
theorem fact647 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact332 fact646 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact648 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact634 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact649 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact335 fact648 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact650 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1275 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1275
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1275
    exact (not_countable))
theorem fact651 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1276 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1277 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic26 _ _ _ fact650 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact652 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact653 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact652 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact654 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact337 fact653 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact655 : ¬(Finite ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1286 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1287 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic26 _ _ _ fact643 («conditional_rule.product-finite» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact656 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact631 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact657 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact339 fact656 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact658 : ¬(TopologyByExample.KCSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1294 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1295 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic61 _ _ _ fact341 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact659 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact334 fact634 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact660 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ fact644 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact661 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1302 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1303 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic26 _ _ _ fact660 («conditional_rule.product-noetherian» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact662 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ _ fact641 fact654 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact663 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact625 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact664 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic36 _ _ _ fact663 fact650 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact665 : ¬(SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1312 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  propLogic27 _ _ fact664 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact666 : TopologyByExample.SoberSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact635 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (WithDiscreteTopology ℝ)))
theorem fact667 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact348 fact666 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact668 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic2 _ _ fact663 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact669 : T0Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact349 fact668 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact670 : ¬(T1Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1323 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1324 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic16 _ _ _ fact351 («conditional_rule.product-t1» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact671 : ¬(T2Space ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1327 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1328 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic16 _ _ _ fact352 («conditional_rule.product-t2» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact672 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact667 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact673 : ¬(ZeroDimensionalSpace ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  have _h1333 : Nonempty TopologyByExample.PosetTwoZeros := condition577
  have _h1334 : Nonempty (WithDiscreteTopology ℝ) := condition638
  propLogic16 _ _ _ fact354 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.PosetTwoZeros)) (Y := (WithDiscreteTopology ℝ)))
theorem fact674 : ¬(BaireSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_baireSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition675 : Nonempty TopologyByExample.RealScottSpace := by
  have h1337 : Nonempty TopologyByExample.RealScottSpace := inferInstance
  exact h1337
theorem fact676 : ¬(BaireSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1338 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1339 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic79 _ _ _ _ _ _ _ fact674 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact677 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1342 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1343 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic80 _ _ _ _ _ fact372 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact678 : TopologyByExample.CSpace TopologyByExample.RealScottSpace := inferInstance
theorem fact679 : LocallyCompactSpace TopologyByExample.RealScottSpace :=
  propLogic2 _ _ fact678 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact680 : TopologyByExample.CoreCompactSpace TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact679 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.RealScottSpace)))
theorem fact681 : TopologyByExample.CoreCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic32 _ _ _ fact680 fact377 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact682 : ¬(TopologyByExample.DSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_dSpace
theorem fact683 : ¬(TopologyByExample.DSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1352 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1353 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic22 _ _ _ fact682 («conditional_rule.product-d-space» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact684 : SecondCountableTopology TopologyByExample.RealScottSpace := inferInstance
theorem fact685 : FirstCountableTopology TopologyByExample.RealScottSpace :=
  propLogic4 _ _ fact684 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.RealScottSpace)))
theorem fact686 : FirstCountableTopology ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic32 _ _ _ fact685 fact382 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact687 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ fact372 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact688 : ¬(TopologyByExample.KCSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1362 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1363 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic78 _ _ _ fact687 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact689 : LocallyCompactSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic32 _ _ _ fact679 fact366 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact690 : T0Space TopologyByExample.RealScottSpace := inferInstance
theorem fact691 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.RealScottSpace) :=
  propLogic44 _ _ _ fact690 fact682 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact692 : ¬(TopologyByExample.SoberSpace TopologyByExample.RealScottSpace) :=
  propLogic0 _ _ fact691 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.RealScottSpace)))
theorem fact693 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1372 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1373 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic22 _ _ _ fact692 («conditional_rule.product-sober» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact694 : ¬(TopologyByExample.TDSpace TopologyByExample.RealScottSpace) := TopologyByExample.RealScottSpace.not_tdSpace
theorem fact695 : ¬(TopologyByExample.TDSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1376 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1377 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic22 _ _ _ fact694 («conditional_rule.product-t-d» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact696 : T0Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic32 _ _ _ fact690 fact389 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact697 : ¬(T1Space TopologyByExample.RealScottSpace) :=
  propLogic5 _ _ fact682 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.RealScottSpace)))
theorem fact698 : ¬(T1Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1384 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1385 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic22 _ _ _ fact697 («conditional_rule.product-t1» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact699 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic5 _ _ fact687 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact700 : ¬(T2Space ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1390 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1391 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic17 _ _ _ fact699 («conditional_rule.product-t2» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact701 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h1394 : Nonempty TopologyByExample.RealScottSpace := condition675
  have _h1395 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition359
  propLogic69 _ _ _ _ _ fact691 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.RealScottSpace)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition702 : Nonempty TopologyByExample.Telophase := by
  have h1398 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1398
theorem fact703 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1399 : Nonempty TopologyByExample.Telophase := condition702
  have _h1400 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic17 _ _ _ fact280 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact704 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact705 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact704 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact706 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1405 : Nonempty TopologyByExample.Telophase := condition702
  have _h1406 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic22 _ _ _ fact705 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact707 : BaireSpace TopologyByExample.Telophase := TopologyByExample.Telophase.baireSpace
theorem fact708 : BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1409 : Nonempty TopologyByExample.Telophase := condition702
  have _h1410 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic81 _ _ _ _ _ _ _ fact707 fact283 fact286 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact709 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact710 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact711 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact705 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
theorem fact712 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic8 _ _ _ fact710 fact711 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact713 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1419 : Nonempty TopologyByExample.Telophase := condition702
  have _h1420 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic22 _ _ _ fact712 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact714 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact715 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1423 : Nonempty TopologyByExample.Telophase := condition702
  have _h1424 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic68 _ _ _ _ _ fact714 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact716 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact717 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact716 fact290 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact718 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1429 : Nonempty TopologyByExample.Telophase := condition702
  have _h1430 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic22 _ _ _ fact704 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact719 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact720 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact719 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact721 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact720 fact292 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact722 : TopologyByExample.DSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.Telophase)))
theorem fact723 : TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact722 fact284 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact724 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact725 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic4 _ _ fact724 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact726 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact725 fact296 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact727 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1445 : Nonempty TopologyByExample.Telophase := condition702
  have _h1446 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic78 _ _ _ fact297 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact728 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact719 fact283 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact729 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic8 _ _ _ fact710 fact711 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact730 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1453 : Nonempty TopologyByExample.Telophase := condition702
  have _h1454 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic69 _ _ _ _ _ fact729 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact731 : SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact724 fact295 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact732 : TopologyByExample.SoberSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_soberSpace
theorem fact733 : TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact732 fact285 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact734 : ¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1461 : Nonempty TopologyByExample.Telophase := condition702
  have _h1462 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic17 _ _ _ fact279 («conditional_rule.product-t-d» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact735 : T0Space TopologyByExample.Telophase :=
  propLogic4 _ _ fact709 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact736 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic32 _ _ _ fact735 fact278 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact737 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1469 : Nonempty TopologyByExample.Telophase := condition702
  have _h1470 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic17 _ _ _ fact299 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact738 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1473 : Nonempty TopologyByExample.Telophase := condition702
  have _h1474 : Nonempty TopologyByExample.NatTopScottSpace := condition360
  propLogic17 _ _ _ fact300 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact739 : TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic2 _ _ fact733 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
theorem fact740 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact741 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact740 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact742 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact741 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact743 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact744 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact745 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1483 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h1483
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact746 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact743 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact747 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact746 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact748 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact749 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic82 _ _ _ _ fact748 fact743 fact741 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact750 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h1492 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h1492
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact751 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact750 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact752 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact753 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ _ fact752 fact750 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact754 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h1499 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h1499
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact755 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact754 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact756 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact757 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic2 _ _ fact756 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact758 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic5 _ _ fact740 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact759 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic83 _ _ _ _ fact748 fact746 fact740 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact760 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact759 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact761 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic36 _ _ _ fact743 fact742 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact762 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic36 _ _ _ fact757 fact751 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact763 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic62 _ _ _ fact748 fact762 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact764 : BaireSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instBaireSpace
theorem fact765 : TopologyByExample.CoherentSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact452 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.SpecRealSpace)))
theorem fact766 : ¬(Finite TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_finite
theorem fact767 : ¬(TopologyByExample.KCSpace TopologyByExample.SpecRealSpace) :=
  propLogic8 _ _ _ fact452 fact766 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.SpecRealSpace)))
theorem fact768 : ¬(T2Space TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact506 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SpecRealSpace)))
theorem fact769 : ¬(TotallySeparatedSpace TopologyByExample.SpecRealSpace) :=
  propLogic5 _ _ fact768 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SpecRealSpace)))
theorem fact770 : ¬(ZeroDimensionalSpace TopologyByExample.SpecRealSpace) :=
  propLogic41 _ _ _ fact477 fact769 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SpecRealSpace)))
theorem fact771 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact772 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact773 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact774 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic58 _ _ _ _ fact771 fact772 fact773 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact775 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic26 _ _ _ fact774 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact776 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact777 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact778 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact779 : TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact777 fact778 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact780 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact777 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact781 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact778 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact782 : TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact780 fact781 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact783 : TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_coherentSpace
theorem fact784 : TopologyByExample.CoherentSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact785 : TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact783 fact784 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact786 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact787 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact788 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact787 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact789 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact788 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact790 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact777 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact791 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact778 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact792 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact790 fact791 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact793 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact794 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact793 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact795 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic2 _ _ fact781 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact796 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact795 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact797 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact794 fact796 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact798 : ¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic26 _ _ _ fact773 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact799 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact788 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact800 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact799 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact801 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact776 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact802 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact772 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact803 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact801 fact802 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact804 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact805 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact786 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact806 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact805 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact807 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic34 _ _ _ fact804 fact806 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact808 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic53 _ _ _ fact790 fact807 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact809 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact808 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact810 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact793 fact795 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact811 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact788 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact812 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact811 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact813 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact814 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic35 _ _ _ fact813 fact801 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact815 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact814 fact772 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact816 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact817 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic26 _ _ _ fact816 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact818 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact819 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic2 _ _ fact818 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact820 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace)) :=
  propLogic66 _ _ _ fact819 fact771 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact821 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact822 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic5 _ _ fact821 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact823 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic34 _ _ _ fact804 fact822 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact824 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic62 _ _ _ fact818 fact823 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact825 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact824 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact826 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact827 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic35 _ _ _ fact804 fact813 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact828 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic40 _ _ _ fact827 fact805 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact829 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic44 _ _ _ fact826 fact828 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact830 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact831 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.PowerNatScottSpace))) :=
  propLogic16 _ _ _ fact807 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact832 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ _ fact280 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact833 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1625 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1626 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic16 _ _ _ fact581 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact834 : ¬(TopologyByExample.BSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact833 («conditional_rule.sum-b-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact835 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact834 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact836 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1633 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1634 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic16 _ _ _ fact580 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact837 : ¬(TopologyByExample.CSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact836 («conditional_rule.sum-c-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact838 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact837 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition839 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1641 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1641
theorem fact840 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1642 : Nonempty TopologyByExample.KhalimskyLine := condition839
  have _h1643 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic21 _ _ _ _ _ fact403 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact841 : ¬(TopologyByExample.CoherentSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic22 _ _ _ fact840 («conditional_rule.sum-coherent» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact842 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact841 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact843 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1650 : Nonempty TopologyByExample.KhalimskyLine := condition839
  have _h1651 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact788 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact844 : ¬(CompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic22 _ _ _ fact843 («conditional_rule.sum-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact845 : ¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact844 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact846 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact794 fact517 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact847 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact590 fact547 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact848 : TopologyByExample.CoreCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact846 fact847 («conditional_rule.sum-core-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact849 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact292 fact848 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact850 : Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact813 fact412 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact851 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact852 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact592 fact851 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact853 : Countable (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact850 fact852 («conditional_rule.sum-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact854 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact293 fact853 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact855 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1674 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1675 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic26 _ _ _ fact550 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact856 : ¬(TopologyByExample.DSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact855 («conditional_rule.sum-d-space» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact857 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact856 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact858 : ¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ _ fact294 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact859 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1684 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic27 _ _ fact575 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact860 : ¬(FirstCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact859 («conditional_rule.sum-first-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact861 : ¬(FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact860 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact862 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact793 fact394 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact863 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact589 fact546 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact864 : LocallyCompactSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact862 fact863 («conditional_rule.sum-locally-compact» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact865 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact283 fact864 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact866 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h1699 : Nonempty TopologyByExample.KhalimskyLine := condition839
  have _h1700 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition401
  propLogic16 _ _ _ fact811 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic22 _ _ _ fact866 («conditional_rule.sum-noetherian» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact868 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact867 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact869 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1707 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1708 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic29 _ _ _ _ _ fact605 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact870 : ¬(TopologyByExample.ScottTopologySpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact869 («conditional_rule.sum-scott» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact871 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact870 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact872 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1715 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic27 _ _ fact607 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact873 : ¬(SecondCountableTopology (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact872 («conditional_rule.sum-second-countable» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact874 : ¬(SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact873 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact875 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1722 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1723 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic16 _ _ _ fact609 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact876 : ¬(TopologyByExample.SoberSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact875 («conditional_rule.sum-sober» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact877 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact876 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact878 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic14 _ _ _ fact279 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact879 : T0Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic3 _ _ _ fact819 fact427 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact880 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ _ fact613 fact561 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact881 : T0Space (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  propLogic23 _ _ _ fact879 fact880 («conditional_rule.sum-t0» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact882 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic24 _ _ _ fact278 fact881 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact883 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h1740 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition578
  have _h1741 : Nonempty TopologyByExample.NatUpperSpace := condition532
  propLogic29 _ _ _ _ _ fact600 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact884 : ¬(TopologyByExample.WellFilteredSpace (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))) :=
  propLogic17 _ _ _ fact883 («conditional_rule.sum-well-filtered» (X := ((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace))) (Y := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact885 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))) :=
  propLogic18 _ _ _ fact884 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (((TopologyByExample.KhalimskyLine) × (TopologyByExample.NonCoherentAlexandrovSpace)) ⊕ ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)))))
theorem fact886 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact887 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact886 fact639 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact888 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact642 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact889 : ¬(CompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact645 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact890 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact891 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact892 : PrespectralSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact891 fact647 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact893 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact894 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact895 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact896 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact895 fact649 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact897 : ¬(Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact651 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact898 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact899 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact898 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact900 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact901 : ¬(Finite ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact902 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic2 _ _ fact893 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact903 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact902 fact657 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact904 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic8 _ _ _ fact890 fact900 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact905 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact904 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact906 : LocallyCompactSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact894 fact659 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact907 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact661 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact908 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact909 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact908 fact662 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact910 : ¬(SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic17 _ _ _ fact665 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact911 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact912 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic44 _ _ _ fact911 fact898 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact913 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact912 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact914 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact913 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact915 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))) :=
  propLogic23 _ _ _ fact911 fact669 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact916 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact917 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact916 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact918 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ fact916 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact919 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact918 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact920 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact912 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact921 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic5 _ _ fact918 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact922 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic41 _ _ _ fact911 fact921 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact923 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ)))) :=
  propLogic22 _ _ _ fact922 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (WithDiscreteTopology ℝ))))
theorem fact924 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact925 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact926 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic13 _ _ _ fact924 fact925 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact927 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact928 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact929 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact928 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact930 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact929 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact931 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic16 _ _ _ fact535 («conditional_rule.sum-baire» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact932 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact933 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact934 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact935 : TopologyByExample.CoherentSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact934 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact936 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact933 fact935 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact937 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact934 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact938 : CompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact541 fact937 («conditional_rule.sum-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact939 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact934 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact940 : PrespectralSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact543 fact939 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact941 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic2 _ _ fact939 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact942 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact941 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact943 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact547 fact942 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact944 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic16 _ _ _ fact550 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact945 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic2 _ _ fact545 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact946 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact947 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact946 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact948 : FirstCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact945 fact947 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact949 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact546 fact941 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact950 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact951 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact952 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact950 fact951 («conditional_rule.sum-scott» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact953 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic35 _ _ _ fact851 fact945 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact954 : SecondCountableTopology ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact953 fact946 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact955 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic16 _ _ _ fact563 («conditional_rule.sum-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact956 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic26 _ _ _ fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact957 : T0Space ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic66 _ _ _ fact561 fact924 («conditional_rule.sum-t0» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact958 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic16 _ _ _ fact562 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact959 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact960 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact929 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact961 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact962 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact961 fact886 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact963 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact928 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact964 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact965 : TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact935 fact964 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact966 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact890 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact967 : CompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact937 fact966 («conditional_rule.sum-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact968 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact939 fact891 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact969 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact942 fact895 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact970 : ¬(TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact898 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact971 : ¬(Finite ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact900 («conditional_rule.sum-finite» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact972 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact947 fact902 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact973 : ¬(TopologyByExample.KCSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact904 («conditional_rule.sum-kc-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact974 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact941 fact894 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact975 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact951 fact908 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact976 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact977 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic35 _ _ _ fact976 fact902 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact978 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact946 fact977 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact979 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact913 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact980 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic22 _ _ _ fact925 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact981 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic23 _ _ _ fact924 fact911 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact982 : ¬(T1Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact916 («conditional_rule.sum-t1» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact983 : ¬(T2Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact918 («conditional_rule.sum-t2» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact984 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact912 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact985 : ¬(ZeroDimensionalSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic17 _ _ _ fact922 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact986 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact987 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact988 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact987 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact989 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact990 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic62 _ _ _ fact988 fact989 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact991 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact714 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact992 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.Telophase) :=
  propLogic5 _ _ fact714 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact993 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic36 _ _ _ fact987 fact986 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact994 : TopologyByExample.WellFilteredSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact732 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.Telophase)))
theorem fact995 : ¬(ZeroDimensionalSpace TopologyByExample.Telophase) :=
  propLogic36 _ _ _ fact719 fact704 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
