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
import TopologyByExample.Operators.OpenExtension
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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosSpace
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DispersionDouble
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.ErdosClopen
public import TopologyByExample.Spaces.ErdosProfile
public import TopologyByExample.Spaces.ErdosProperties
public import TopologyByExample.Spaces.ErdosSigmaCompact
public import TopologyByExample.Spaces.ErdosSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.KhalimskyLine
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RationalErdosDimension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TwoLimitSequence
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
import TopologyByExample.Theorems.MultipleOriginArcs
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
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.ArensFort)))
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
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T0Space TopologyByExample.ArensFort :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensFort)))
theorem fact11 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact11 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic72 _ _ _ _ fact0 fact12 fact5 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact14 : ¬(PrespectralSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) := TopologyByExample.rightOrderRationalUnitInterval_not_prespectralSpace
theorem fact15 : ¬(TopologyByExample.BSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact16 : ¬(AlexandrovDiscrete (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact17 : ¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic18 _ _ fact16 («conditional_rule.closed-extension-alexandrov-reflection» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact18 : ¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact15 («conditional_rule.closed-extension-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact19 : BaireSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic13 _ («conditional_rule.closed-extension-baire» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact20 : TopologyByExample.CoherentSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_coherentSpace
theorem fact21 : TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact20 («conditional_rule.closed-extension-coherent» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact22 : CompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h31 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h31
    exact (TopologyByExample.RightOrderTopologies.compactSpace h_has_bot))
theorem fact23 : CompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact22 («conditional_rule.closed-extension-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact24 : ¬(PrespectralSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact14 («conditional_rule.closed-extension-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact25 : TopologyByExample.CSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.rightOrderRationalUnitInterval_cSpace
theorem fact26 : LocallyCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact25 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact27 : TopologyByExample.CoreCompactSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact28 : TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact27 («conditional_rule.closed-extension-core-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact29 : Countable (Topology.WithUpper (Icc (0 : ℚ) 1)) := TopologyByExample.RightOrderSourceRepresentatives.rational_interval_countable
theorem fact30 : Countable (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact29 («conditional_rule.closed-extension-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact31 : ¬(TopologyByExample.DSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic73 _ _ _ _ fact29 fact25 fact15 (fun _ _ _ ↦ «conditional_rule.countable-c-space-d-space-implies-b-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact32 : ¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact31 («conditional_rule.closed-extension-d-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact33 : T0Space (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  have h51 : ¬WellFoundedGT (Icc (0 : ℚ) 1) := TopologyByExample.RightOrderSourceRepresentatives.interval_not_wellFoundedGT ℚ
  (by
    let X := Icc (0 : ℚ) 1
    let h_not_reverse_well_ordered := h51
    exact (TopologyByExample.RightOrderTopologies.not_scatteredSpace h_not_reverse_well_ordered))
theorem fact35 : ¬(Finite (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic42 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact36 : ¬(Finite (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact35 («conditional_rule.closed-extension-finite» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact37 : SecondCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  have h57 : ∃ f : (Icc (0 : ℚ) 1) → ℝ, StrictMono f := TopologyByExample.RightOrderSourceRepresentatives.countable_embeds_real _
  (by
    let X := Icc (0 : ℚ) 1
    let h_embeds_in_reals := h57
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact38 : FirstCountableTopology (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact37 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact39 : FirstCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact38 («conditional_rule.closed-extension-first-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition40 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := by
  have h62 : ∃ x : (Icc (0 : ℚ) 1), IsBot x := ⟨⊥, isBot_bot⟩
  have h63 : Nonempty (Icc (0 : ℚ) 1) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h62
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Icc (0 : ℚ) 1) := h63
  have h61 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := (by
    let X := Icc (0 : ℚ) 1
    let h_has_bot := h62
    let h_nonempty := h63
    exact (inferInstance))
  exact h61
theorem fact41 : ¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h64 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition40
  propLogic15 _ («conditional_rule.closed-extension-not-kc-space» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact42 : LocallyCompactSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact26 («conditional_rule.closed-extension-locally-compact» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact43 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact44 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact43 («conditional_rule.closed-extension-noetherian» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact45 : SecondCountableTopology (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact37 («conditional_rule.closed-extension-second-countable» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact46 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic74 _ _ _ _ fact29 fact26 fact14 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-compact-open-basis» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact47 : ¬(TopologyByExample.SoberSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact48 : ¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact47 («conditional_rule.closed-extension-sober» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact49 : ¬(TopologyByExample.TDSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact25 fact16 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact50 : ¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact49 («conditional_rule.closed-extension-t-d» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact51 : T0Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic28 _ _ fact33 («conditional_rule.closed-extension-t0» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact52 : ¬(T1Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h87 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition40
  propLogic15 _ («conditional_rule.closed-extension-not-t1» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact53 : ¬(T2Space (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h90 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition40
  propLogic15 _ («conditional_rule.closed-extension-not-t2» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact54 : ¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  propLogic22 _ _ fact46 («conditional_rule.closed-extension-well-filtered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact55 : ¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (Topology.WithUpper (Icc (0 : ℚ) 1)))) :=
  have _h95 : Nonempty (Topology.WithUpper (Icc (0 : ℚ) 1)) := condition40
  propLogic15 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact56 : PreconnectedSpace (CofiniteTopology ℕ) :=
  have h100 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h100
  (by
    let X := ℕ
    let h_infinite := h100
    exact (inferInstance))
theorem fact57 : ¬(TopologyByExample.PathPreconnectedSpace (CofiniteTopology ℕ)) :=
  have h102 : Countable ℕ := inferInstance
  let : Countable ℕ := h102
  have h103 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h103
  (by
    let X := ℕ
    let h_countable := h102
    let h_infinite := h103
    exact (fun h ↦ TopologyByExample.CofiniteTopology.not_forall_joined h.joined))
theorem fact58 : ¬(LocallyPathConnectedSpace (CofiniteTopology ℕ)) :=
  propLogic54 _ _ _ fact56 fact57 (fun _ _ ↦ «conditional_rule.connected-locally-path-connected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact59 : ¬(AlexandrovDiscrete (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact60 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact61 : TopologyByExample.DSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (CofiniteTopology ℕ)))
theorem fact62 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact63 : ¬(TopologyByExample.SoberSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact64 : ¬(TopologyByExample.CSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact61 fact63 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (CofiniteTopology ℕ)))
theorem fact65 : ¬(TopologyByExample.BSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (CofiniteTopology ℕ)))
theorem fact66 : Countable (CofiniteTopology ℕ) :=
  have h118 : Countable ℕ := inferInstance
  let : Countable ℕ := h118
  (by
    let X := ℕ
    let h_countable := h118
    exact (TopologyByExample.CofiniteTopology.countable))
theorem fact67 : ¬(TopologyByExample.HasIsolatedPoint (CofiniteTopology ℕ)) :=
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  (by
    let X := ℕ
    let h_infinite := h120
    exact (TopologyByExample.CofiniteTopology.not_hasIsolatedPoint))
theorem fact68 : ¬(¬ IsMeagre (Set.univ : Set (CofiniteTopology ℕ))) :=
  propLogic55 _ _ _ _ fact66 fact60 fact67 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (CofiniteTopology ℕ)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition69 : Nonempty (CofiniteTopology ℕ) := by
  have h123 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h123
  have h122 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h123
    exact (inferInstance))
  exact h122
theorem fact70 : ¬(BaireSpace (CofiniteTopology ℕ)) :=
  have _h124 : Nonempty (CofiniteTopology ℕ) := condition69
  propLogic0 _ _ fact68 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (CofiniteTopology ℕ)))
theorem fact71 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact72 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact73 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact74 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact75 : PreirreducibleSpace (CofiniteTopology ℕ) :=
  have h135 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h135
  (by
    let X := ℕ
    let h_infinite := h135
    exact (TopologyByExample.CofiniteTopology.preirreducibleSpace))
theorem fact76 : TopologyByExample.StronglyConnectedSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact75 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (CofiniteTopology ℕ)))
theorem fact77 : ¬(TopologyByExample.UltraconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.ultraconnected-implies-path-connected» (X := (CofiniteTopology ℕ)))
theorem fact78 : ¬(NormalSpace (CofiniteTopology ℕ)) :=
  propLogic33 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (CofiniteTopology ℕ)))
theorem fact79 : ¬(CompletelyNormalSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (CofiniteTopology ℕ)))
theorem fact80 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact81 : TopologyByExample.CoreCompactSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (CofiniteTopology ℕ)))
theorem fact82 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_cdh
theorem fact83 : ¬(TopologyByExample.CountableHomeomorphismGroup (CofiniteTopology ℕ)) := TopologyByExample.HomeoGroups.cofiniteNat_not_countableHomeo
theorem fact84 : ¬(DiscreteTopology (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (CofiniteTopology ℕ)))
theorem fact85 : ¬(TopologyByExample.FiniteHomeomorphismGroup (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (CofiniteTopology ℕ)))
theorem fact86 : ¬(Finite (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (CofiniteTopology ℕ)))
theorem fact87 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h153 : Countable ℕ := inferInstance
  let : Countable ℕ := h153
  (by
    let X := ℕ
    let h_countable := h153
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact88 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact89 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact90 : TopologyByExample.TDSpace (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (CofiniteTopology ℕ)))
theorem fact91 : ¬(TopologyByExample.ScottTopologySpace (CofiniteTopology ℕ)) :=
  propLogic10 _ _ _ fact90 fact59 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (CofiniteTopology ℕ)))
theorem fact92 : T0Space (CofiniteTopology ℕ) :=
  propLogic3 _ _ fact60 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (CofiniteTopology ℕ)))
theorem fact93 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h164 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h164
  (by
    let X := ℕ
    let h_infinite := h164
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact94 : ¬(TotallyDisconnectedSpace (CofiniteTopology ℕ)) :=
  propLogic38 _ _ _ fact56 fact84 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (CofiniteTopology ℕ)))
theorem fact95 : ¬(ZeroDimensionalSpace (CofiniteTopology ℕ)) :=
  have _h168 : Nonempty (CofiniteTopology ℕ) := condition69
  propLogic56 _ _ _ _ _ _ fact73 fact87 fact60 fact67 fact82 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (CofiniteTopology ℕ)) (h5 := h5))
theorem fact96 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact97 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact98 : ZeroDimensionalSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact99 : AlexandrovDiscrete ℕ :=
  propLogic25 _ _ _ fact97 fact98 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact100 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact101 : BaireSpace ℕ :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ)))
theorem fact102 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact103 : T2Space ℕ :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact104 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact105 : TopologyByExample.CoherentSpace ℕ :=
  propLogic3 _ _ fact104 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact106 : ¬(Finite ℕ) :=
  have h191 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h191
  (by
    let X := ℕ
    let h_infinite := h191
    exact (Infinite.not_finite))
theorem fact107 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact96 fact106 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact108 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact109 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact97 fact108 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact110 : PrespectralSpace ℕ :=
  propLogic49 _ _ _ fact98 fact109 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (ℕ)))
theorem fact111 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact109 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact112 : Countable ℕ :=
  have h200 : Countable ℕ := inferInstance
  let : Countable ℕ := h200
  (by
    let X := ℕ
    let h_countable := h200
    exact (inferInstance))
theorem fact113 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact114 : ∀ S : Set (Set ℕ), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic3 _ _ fact113 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (ℕ)))
theorem fact115 : T1Space ℕ :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact116 : TopologyByExample.DSpace ℕ :=
  propLogic3 _ _ fact115 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact117 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact108 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact118 : FirstCountableTopology ℕ :=
  propLogic3 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact119 : ¬(TopologicalSpace.NoetherianSpace ℕ) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℕ)))
theorem fact120 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact121 : TopologyByExample.SoberSpace ℕ :=
  propLogic3 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℕ)))
theorem fact122 : T0Space ℕ :=
  propLogic4 _ _ fact120 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact123 : TopologyByExample.TDSpace ℕ :=
  propLogic5 _ _ _ fact122 fact99 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (ℕ)))
theorem fact124 : WeaklyLocallyCompactSpace ℕ :=
  propLogic4 _ _ fact96 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact125 : TopologicalSpace.MetrizableSpace TopologyByExample.ErdosSpace := inferInstance
theorem fact126 : T2Space TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact125 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ErdosSpace)))
theorem fact127 : T1Space TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ErdosSpace)))
theorem fact128 : ¬(ZeroDimensionalSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_zeroDimensionalSpace
theorem fact129 : ¬(DiscreteTopology TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact128 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact130 : ¬(AlexandrovDiscrete TopologyByExample.ErdosSpace) :=
  propLogic42 _ _ _ fact127 fact129 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ErdosSpace)))
theorem fact131 : TopologyByExample.KCSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ErdosSpace)))
theorem fact132 : ¬(PrespectralSpace TopologyByExample.ErdosSpace) :=
  propLogic2 _ _ _ fact131 fact128 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.ErdosSpace)))
theorem fact133 : ¬(TopologyByExample.BSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.ErdosSpace)))
theorem fact134 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.ErdosSpace)) := TopologyByExample.ErdosSpace.not_secondCategory
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition135 : Nonempty TopologyByExample.ErdosSpace := by
  have h240 : Nonempty TopologyByExample.ErdosSpace := inferInstance
  exact h240
theorem fact136 : ¬(BaireSpace TopologyByExample.ErdosSpace) :=
  have _h241 : Nonempty TopologyByExample.ErdosSpace := condition135
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.ErdosSpace)))
theorem fact137 : SecondCountableTopology TopologyByExample.ErdosSpace := inferInstance
theorem fact138 : LindelofSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.ErdosSpace)))
theorem fact139 : ¬(SigmaCompactSpace TopologyByExample.ErdosSpace) := TopologyByExample.ErdosSpace.not_sigmaCompactSpace
theorem fact140 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic38 _ _ _ fact138 fact139 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact141 : ¬(LocallyCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact142 : ¬(TopologyByExample.CSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact143 : TopologyByExample.CoherentSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact131 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ErdosSpace)))
theorem fact144 : ¬(CompactSpace TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact145 : TopologyByExample.SoberSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.ErdosSpace)))
theorem fact146 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.ErdosSpace) :=
  propLogic9 _ _ _ fact145 fact141 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact147 : ¬(Countable TopologyByExample.ErdosSpace) :=
  propLogic0 _ _ fact139 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact148 : TopologyByExample.DSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.ErdosSpace)))
theorem fact149 : ¬(Finite TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact150 : FirstCountableTopology TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact137 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ErdosSpace)))
theorem fact151 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.ErdosSpace) :=
  propLogic1 _ _ fact144 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.ErdosSpace)))
theorem fact152 : TopologyByExample.TDSpace TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.ErdosSpace)))
theorem fact153 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ErdosSpace) :=
  propLogic10 _ _ _ fact152 fact130 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.ErdosSpace)))
theorem fact154 : T0Space TopologyByExample.ErdosSpace :=
  propLogic3 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.ErdosSpace)))
theorem fact155 : TopologyByExample.WellFilteredSpace TopologyByExample.ErdosSpace :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ErdosSpace)))
theorem fact156 : ¬(FirstCountableTopology TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_firstCountableTopology
theorem fact157 : ¬(AlexandrovDiscrete TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact158 : Countable TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact159 : ¬(SecondCountableTopology TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact160 : ¬(TopologyByExample.CSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic2 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact161 : ¬(TopologyByExample.BSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact160 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact162 : ¬(BaireSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.johnstoneDcpo_not_baireSpace
theorem fact163 : TopologyByExample.CoherentSpace TopologyByExample.JohnstoneDcpoSpace := TopologyByExample.johnstoneDcpo_coherentSpace
theorem fact164 : ¬(CompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_compactSpace
theorem fact165 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_coreCompactSpace
theorem fact166 : ¬(LocallyCompactSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact165 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact167 : ¬(PrespectralSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact168 : TopologyByExample.DSpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact169 : ¬(Finite TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_finite
theorem fact170 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_wellFilteredSpace
theorem fact171 : ¬(TopologyByExample.KCSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact172 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact173 : TopologyByExample.ScottTopologySpace TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact174 : ¬(TopologyByExample.SoberSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic0 _ _ fact170 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact175 : ¬(TopologyByExample.TDSpace TopologyByExample.JohnstoneDcpoSpace) := TopologyByExample.JohnstoneDcpoSpace.not_tdSpace
theorem fact176 : T0Space TopologyByExample.JohnstoneDcpoSpace := inferInstance
theorem fact177 : ¬(T1Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact178 : ¬(T2Space TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact177 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact179 : ¬(TotallySeparatedSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic1 _ _ fact178 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact180 : ¬(ZeroDimensionalSpace TopologyByExample.JohnstoneDcpoSpace) :=
  propLogic6 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.JohnstoneDcpoSpace)))
theorem fact181 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
theorem fact182 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
theorem fact183 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
theorem fact184 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
theorem fact185 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
theorem fact186 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic32 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact187 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact188 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact189 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
theorem fact190 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
theorem fact191 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
theorem fact192 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
theorem fact193 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
theorem fact194 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
theorem fact195 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
theorem fact196 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact187 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact197 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
theorem fact198 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
theorem fact199 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
theorem fact200 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact199 fact187 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
theorem fact201 : T1Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
theorem fact202 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
theorem fact203 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic33 _ _ _ fact201 fact202 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
theorem fact204 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact205 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h339 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * -
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h338 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic71 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact198 fact181 h339
  exact h338
theorem fact206 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic42 _ _ _ fact201 fact205 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
theorem fact207 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
theorem fact208 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
theorem fact209 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
theorem fact210 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
theorem fact211 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact210 fact183 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
theorem fact212 : T0Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
theorem fact213 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact191 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
theorem fact214 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
theorem fact215 : ¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_prespectralSpace
theorem fact216 : ¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact217 : ¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact218 : ¬(TopologyByExample.ArcConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h360 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h360
  (by
    let I := Bool
    let h_nontrivial := h360
    exact (TopologyByExample.not_arcConnectedSpace_lineWithOrigins))
theorem fact219 : BaireSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.baireSpace))
theorem fact220 : T1Space (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.t1Space))
theorem fact221 : TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact222 : ¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic10 _ _ _ fact221 fact217 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact223 : ¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool)) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_not_coherentSpace
theorem fact224 : ¬(TopologyByExample.PseudocompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  have h370 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h370
  have h371 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h370
    exact (inferInstance))
  let : Nonempty Bool := h371
  (by
    let I := Bool
    let h_nontrivial := h370
    let h_nonempty := h371
    exact (TopologyByExample.LineWithOrigins.not_pseudocompactSpace))
theorem fact225 : ¬(CountablyCompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact226 : ¬(CompactSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact227 : TopologyByExample.PathPreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.pathPreconnectedSpace))
theorem fact228 : PreconnectedSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact227 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact229 : LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.locallyCompactSpace))
theorem fact230 : TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact229 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact231 : ¬(TopologyByExample.StronglyConnectedSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact224 (fun _ ↦ «conditional_rule.strongly-connected-implies-pseudocompact» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact232 : ¬(Countable (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic54 _ _ _ fact228 fact231 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact233 : TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact235 : ¬(Finite (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.finite-implies-noetherian» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact236 : ¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact237 : ¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic10 _ _ _ fact221 fact217 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact238 : TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool) := TopologyByExample.DomainTheorySeedValues.lineTwoOrigins_soberSpace
theorem fact239 : T0Space (TopologyByExample.LineWithOrigins Bool) :=
  propLogic3 _ _ fact220 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact240 : ¬(T2Space (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic40 _ _ _ fact227 fact218 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact241 : ¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool)) :=
  propLogic40 _ _ _ fact229 fact215 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (TopologyByExample.LineWithOrigins Bool)))
theorem fact242 : AlexandrovDiscrete TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instAlexandrovDiscrete
theorem fact243 : TopologyByExample.BSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact244 : BaireSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instBaireSpace
theorem fact245 : TopologyByExample.CSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact243 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact246 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instNoetherianSpace
theorem fact247 : TopologyByExample.CoherentSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact248 : CompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact249 : PrespectralSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact250 : LocallyCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact251 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact252 : Countable TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instCountable
theorem fact253 : ¬(TopologyByExample.DSpace TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_dSpace
theorem fact254 : ¬(Finite TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_finite
theorem fact255 : FirstCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact256 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic10 _ _ _ fact246 fact254 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact257 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instScottTopologySpace
theorem fact258 : SecondCountableTopology TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic39 _ _ _ fact252 fact255 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact259 : T0Space TopologyByExample.NatTwoTopsAlexSpace := TopologyByExample.NatTwoTopsAlexSpace.instT0Space
theorem fact260 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic32 _ _ _ fact259 fact253 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact261 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact262 : TopologyByExample.TDSpace TopologyByExample.NatTwoTopsAlexSpace :=
  propLogic5 _ _ _ fact259 fact242 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact263 : ¬(T1Space TopologyByExample.NatTwoTopsAlexSpace) := TopologyByExample.NatTwoTopsAlexSpace.not_t1Space
theorem fact264 : ¬(T2Space TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact263 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact265 : ¬(TotallySeparatedSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact266 : ¬(ZeroDimensionalSpace TopologyByExample.NatTwoTopsAlexSpace) :=
  propLogic6 _ _ _ fact259 fact265 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact267 : AlexandrovDiscrete TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact268 : TopologyByExample.BSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact269 : TopologyByExample.CSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact270 : ¬(TopologyByExample.CoherentSpace TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_coherentSpace
theorem fact271 : CompactSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact272 : PrespectralSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact268 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact273 : LocallyCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact274 : TopologyByExample.CoreCompactSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic3 _ _ fact273 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact275 : Countable TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact276 : TopologyByExample.DSpace TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact277 : ¬(Finite TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_finite
theorem fact278 : FirstCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact267 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact279 : ¬(TopologyByExample.KCSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact280 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact281 : SecondCountableTopology TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic39 _ _ _ fact275 fact278 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact282 : TopologyByExample.SoberSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic39 _ _ _ fact269 fact276 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact283 : T0Space TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
theorem fact284 : TopologyByExample.TDSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic5 _ _ _ fact283 fact267 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact285 : ¬(T1Space TopologyByExample.NonCoherentAlexandrovSpace) := TopologyByExample.NonCoherentAlexandrovSpace.not_t1Space
theorem fact286 : ¬(T2Space TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact285 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact287 : ¬(TotallySeparatedSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic1 _ _ fact286 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact288 : TopologyByExample.WellFilteredSpace TopologyByExample.NonCoherentAlexandrovSpace :=
  propLogic4 _ _ fact282 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact289 : ¬(ZeroDimensionalSpace TopologyByExample.NonCoherentAlexandrovSpace) :=
  propLogic6 _ _ _ fact283 fact287 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact290 : ¬(FirstCountableTopology TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_firstCountableTopology
theorem fact291 : ¬(AlexandrovDiscrete TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic0 _ _ fact290 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact292 : TopologyByExample.BSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact293 : TopologyByExample.CSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact292 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact294 : TopologicalSpace.NoetherianSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact295 : TopologyByExample.CoherentSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact296 : ¬(Countable TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_countable
theorem fact297 : TopologyByExample.DSpace TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact298 : ¬(Finite TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact296 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact299 : ¬(TopologyByExample.KCSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic10 _ _ _ fact294 fact298 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact300 : TopologyByExample.ScottTopologySpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic39 _ _ _ fact293 fact297 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact301 : ¬(SecondCountableTopology TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact302 : TopologyByExample.SoberSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic39 _ _ _ fact293 fact297 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact303 : ¬(TopologyByExample.TDSpace TopologyByExample.OmegaOneSuccScottSpace) := TopologyByExample.OmegaOneSuccScottSpace.not_tdSpace
theorem fact304 : T0Space TopologyByExample.OmegaOneSuccScottSpace := inferInstance
theorem fact305 : ¬(T1Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact306 : ¬(T2Space TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact305 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact307 : ¬(TotallySeparatedSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact308 : TopologyByExample.WellFilteredSpace TopologyByExample.OmegaOneSuccScottSpace :=
  propLogic4 _ _ fact302 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact309 : ¬(ZeroDimensionalSpace TopologyByExample.OmegaOneSuccScottSpace) :=
  propLogic6 _ _ _ fact304 fact307 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.OmegaOneSuccScottSpace)))
theorem fact310 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact311 : T2Space ℝ :=
  propLogic4 _ _ fact310 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact312 : T1Space ℝ :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact313 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact314 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact315 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition316 : Nonempty ℝ := by
  have h498 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h498
theorem fact317 : ¬(Subsingleton ℝ) :=
  have _h499 : Nonempty ℝ := condition316
  propLogic1 _ _ fact315 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact318 : ¬(DiscreteTopology ℝ) :=
  propLogic71 _ _ _ fact314 fact317 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact319 : ¬(AlexandrovDiscrete ℝ) :=
  propLogic42 _ _ _ fact312 fact318 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (ℝ)))
theorem fact320 : ¬(AlexandrovDiscrete (ℝ × ℝ)) :=
  have _h503 : Nonempty ℝ := condition316
  have _h504 : Nonempty ℝ := condition316
  propLogic75 _ _ fact319 («conditional_rule.product-alexandrov» (X := (ℝ)) (Y := (ℝ)))
theorem fact321 : TopologyByExample.KCSpace ℝ :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ)))
theorem fact322 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact323 : ¬(IndiscreteTopology ℝ) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact324 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic38 _ _ _ fact314 fact323 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact325 : ¬(PrespectralSpace ℝ) :=
  propLogic2 _ _ _ fact321 fact324 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (ℝ)))
theorem fact326 : ¬(TopologyByExample.BSpace ℝ) :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (ℝ)))
theorem fact327 : ¬(TopologyByExample.BSpace (ℝ × ℝ)) :=
  have _h517 : Nonempty ℝ := condition316
  have _h518 : Nonempty ℝ := condition316
  propLogic75 _ _ fact326 («conditional_rule.product-b-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact328 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact329 : BaireSpace ℝ :=
  propLogic3 _ _ fact328 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℝ)))
theorem fact330 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact331 : LocallyCompactSpace ℝ :=
  propLogic39 _ _ _ fact314 fact330 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact332 : TopologyByExample.WellFilteredSpace ℝ :=
  propLogic4 _ _ fact321 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (ℝ)))
theorem fact333 : BaireSpace (ℝ × ℝ) :=
  have _h527 : Nonempty ℝ := condition316
  have _h528 : Nonempty ℝ := condition316
  propLogic76 _ _ _ _ _ fact329 fact331 fact332 («conditional_rule.product-baire-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact334 : TopologyByExample.TDSpace ℝ :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (ℝ)))
theorem fact335 : ¬(TopologyByExample.CSpace ℝ) :=
  propLogic10 _ _ _ fact334 fact319 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (ℝ)))
theorem fact336 : ¬(TopologyByExample.CSpace (ℝ × ℝ)) :=
  have _h535 : Nonempty ℝ := condition316
  have _h536 : Nonempty ℝ := condition316
  propLogic75 _ _ fact335 («conditional_rule.product-c-space» (X := (ℝ)) (Y := (ℝ)))
theorem fact337 : T2Space (ℝ × ℝ) :=
  propLogic77 _ _ fact311 fact311 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact338 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact337 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact339 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact338 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact340 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h545 : Nonempty ℝ := condition316
  have _h546 : Nonempty ℝ := condition316
  propLogic75 _ _ fact322 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact341 : ¬(PrespectralSpace (ℝ × ℝ)) :=
  have _h549 : Nonempty ℝ := condition316
  have _h550 : Nonempty ℝ := condition316
  propLogic75 _ _ fact325 («conditional_rule.product-compact-open-basis» (X := (ℝ)) (Y := (ℝ)))
theorem fact342 : TopologyByExample.CoreCompactSpace ℝ :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℝ)))
theorem fact343 : TopologyByExample.CoreCompactSpace (ℝ × ℝ) :=
  propLogic77 _ _ fact342 fact342 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact344 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact345 : ¬(Countable ℝ) :=
  propLogic71 _ _ _ fact344 fact317 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact346 : ¬(Countable (ℝ × ℝ)) :=
  have _h559 : Nonempty ℝ := condition316
  have _h560 : Nonempty ℝ := condition316
  propLogic75 _ _ fact345 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact347 : TopologyByExample.DSpace ℝ :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℝ)))
theorem fact348 : TopologyByExample.DSpace (ℝ × ℝ) :=
  propLogic77 _ _ fact347 fact347 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact349 : ¬(Finite ℝ) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact350 : ¬(Finite (ℝ × ℝ)) :=
  have _h569 : Nonempty ℝ := condition316
  have _h570 : Nonempty ℝ := condition316
  propLogic75 _ _ fact349 («conditional_rule.product-finite» (X := (ℝ)) (Y := (ℝ)))
theorem fact351 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact330 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact352 : FirstCountableTopology ℝ :=
  propLogic3 _ _ fact351 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact353 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic77 _ _ fact352 fact352 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact354 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic77 _ _ fact331 fact331 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact355 : ¬(TopologicalSpace.NoetherianSpace ℝ) :=
  propLogic1 _ _ fact322 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (ℝ)))
theorem fact356 : ¬(TopologicalSpace.NoetherianSpace (ℝ × ℝ)) :=
  have _h583 : Nonempty ℝ := condition316
  have _h584 : Nonempty ℝ := condition316
  propLogic75 _ _ fact355 («conditional_rule.product-noetherian» (X := (ℝ)) (Y := (ℝ)))
theorem fact357 : ¬(TopologyByExample.ScottTopologySpace ℝ) :=
  propLogic10 _ _ _ fact334 fact319 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (ℝ)))
theorem fact358 : ¬(TopologyByExample.ScottTopologySpace (ℝ × ℝ)) :=
  have _h589 : Nonempty ℝ := condition316
  have _h590 : Nonempty ℝ := condition316
  propLogic78 _ _ _ fact357 («conditional_rule.product-scott-transfers» (X := (ℝ)) (Y := (ℝ)))
theorem fact359 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic77 _ _ fact351 fact351 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact360 : TopologyByExample.SoberSpace ℝ :=
  propLogic3 _ _ fact311 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (ℝ)))
theorem fact361 : TopologyByExample.SoberSpace (ℝ × ℝ) :=
  propLogic77 _ _ fact360 fact360 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact362 : TopologyByExample.TDSpace (ℝ × ℝ) :=
  propLogic77 _ _ fact334 fact334 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact363 : T0Space ℝ :=
  propLogic3 _ _ fact312 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact364 : T0Space (ℝ × ℝ) :=
  propLogic77 _ _ fact363 fact363 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact365 : T1Space (ℝ × ℝ) :=
  propLogic77 _ _ fact312 fact312 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact366 : TopologyByExample.WellFilteredSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact361 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (ℝ × ℝ)))
theorem fact367 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h609 : Nonempty ℝ := condition316
  have _h610 : Nonempty ℝ := condition316
  propLogic75 _ _ fact324 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact368 : ¬(FirstCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_firstCountableTopology
theorem fact369 : ¬(AlexandrovDiscrete TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition370 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h615 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h615
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition371 : Nonempty TopologyByExample.NatUpperSpace := by
  have h617 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h617
theorem fact372 : ¬(AlexandrovDiscrete ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h616 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h618 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact369 («conditional_rule.product-alexandrov» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact373 : ¬(TopologyByExample.CSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_cSpace
theorem fact374 : ¬(TopologyByExample.BSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact373 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact375 : ¬(TopologyByExample.BSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h623 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h624 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact374 («conditional_rule.product-b-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact376 : ¬(BaireSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_baireSpace
theorem fact377 : ¬(BaireSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h627 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h628 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic51 _ _ _ _ _ _ _ fact376 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact378 : ¬(TopologyByExample.CSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h631 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h632 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact373 («conditional_rule.product-c-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact379 : TopologicalSpace.NoetherianSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact380 : TopologicalSpace.NoetherianSpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact381 : TopologicalSpace.NoetherianSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact379 fact380 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact382 : TopologyByExample.CoherentSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ fact381 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))))
theorem fact383 : PrespectralSpace TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact384 : LocallyCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic4 _ _ fact383 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact385 : TopologyByExample.CoreCompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact384 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact386 : AlexandrovDiscrete TopologyByExample.NatUpperSpace := inferInstance
theorem fact387 : LocallyCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact388 : TopologyByExample.CoreCompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact387 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact389 : TopologyByExample.CoreCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact385 fact388 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact390 : Countable TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact391 : Countable TopologyByExample.NatUpperSpace := inferInstance
theorem fact392 : Countable ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact390 fact391 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact393 : ¬(TopologyByExample.DSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_dSpace
theorem fact394 : ¬(TopologyByExample.DSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h651 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h652 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic29 _ _ _ fact393 («conditional_rule.product-d-space» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact395 : ¬(Finite TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_finite
theorem fact396 : ¬(Finite ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h655 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h656 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact395 («conditional_rule.product-finite» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact397 : ¬(FirstCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h659 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic11 _ _ fact368 («conditional_rule.product-first-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact398 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_wellFilteredSpace
theorem fact399 : ¬(TopologyByExample.KCSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact400 : ¬(TopologyByExample.KCSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h664 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h665 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic53 _ _ _ fact399 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact401 : LocallyCompactSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact384 fact387 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact402 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.AlmostDisjointNoetherianNat) := TopologyByExample.AlmostDisjointNoetherianNat.not_scottTopologySpace
theorem fact403 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h670 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h671 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic30 _ _ _ _ _ fact402 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact404 : ¬(SecondCountableTopology TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact368 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact405 : ¬(SecondCountableTopology ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h676 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic11 _ _ fact404 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact406 : ¬(TopologyByExample.SoberSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic0 _ _ fact398 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact407 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h681 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h682 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact406 («conditional_rule.product-sober» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact408 : T1Space TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
theorem fact409 : TopologyByExample.TDSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact410 : T0Space TopologyByExample.NatUpperSpace := inferInstance
theorem fact411 : TopologyByExample.TDSpace TopologyByExample.NatUpperSpace :=
  propLogic5 _ _ _ fact410 fact386 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatUpperSpace)))
theorem fact412 : TopologyByExample.TDSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact409 fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact413 : T0Space TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact408 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact414 : T0Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact413 fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact415 : ¬(T1Space TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_t1Space
theorem fact416 : ¬(T1Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h695 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h696 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic29 _ _ _ fact415 («conditional_rule.product-t1» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact417 : CompactSpace TopologyByExample.AlmostDisjointNoetherianNat :=
  propLogic3 _ _ fact379 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact418 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact376 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact419 : ¬(T2Space TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic50 _ _ _ _ fact417 fact390 fact418 (fun _ _ _ ↦ «conditional_rule.compact-t2-countable-implies-scattered» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact420 : ¬(T2Space ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h705 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h706 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact419 («conditional_rule.product-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact421 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h709 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h710 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic30 _ _ _ _ _ fact398 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact422 : ¬(TotallySeparatedSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic1 _ _ fact419 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact423 : ¬(ZeroDimensionalSpace TopologyByExample.AlmostDisjointNoetherianNat) :=
  propLogic6 _ _ _ fact413 fact422 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.AlmostDisjointNoetherianNat)))
theorem fact424 : ¬(ZeroDimensionalSpace ((TopologyByExample.AlmostDisjointNoetherianNat) × (TopologyByExample.NatUpperSpace))) :=
  have _h717 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition370
  have _h718 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact423 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.AlmostDisjointNoetherianNat)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact425 : BaireSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h722 : ∃ x : (Set.Icc (0 : ℚ) 1), IsTop x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isTop
  have h723 : ∀ s : Set (Set.Icc (0 : ℚ) 1), s.Countable → BddAbove s := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h722
    exact (by solve_by_elim only [Nonempty.intro h_has_top.choose, TopologyByExample.RightOrderTopologies.countableBounded_of_isTop h_has_top]))
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_top := h722
    let h_countable_bounded := h723
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition426 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := by
  have h725 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  have h726 : Nonempty (Set.Icc (0 : ℚ) 1) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h725
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty (Set.Icc (0 : ℚ) 1) := h726
  have h724 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h725
    let h_nonempty := h726
    exact (inferInstance))
  exact h724
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition427 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h728 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h728
theorem fact428 : BaireSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  have _h727 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic52 _ _ _ _ _ _ _ fact425 fact273 fact288 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact429 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h732 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic23 _ _ _ _ _ fact270 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact430 : CompactSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h737 : ∃ x : (Set.Icc (0 : ℚ) 1), IsBot x := TopologyByExample.ClosedRayTopologies.rationalsIcc_exists_isBot
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_has_bot := h737
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact431 : CompactSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact430 fact271 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact432 : T0Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact433 : AlexandrovDiscrete (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (inferInstance))
theorem fact434 : SecondCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  have h744 : Countable (Set.Icc (0 : ℚ) 1) := inferInstance
  let : Countable (Set.Icc (0 : ℚ) 1) := h744
  (by
    let X := Set.Icc (0 : ℚ) 1
    let h_countable := h744
    exact (TopologyByExample.ClosedRayTopologies.secondCountableTopology))
theorem fact435 : Countable (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic79 _ _ _ _ fact432 fact433 fact434 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact436 : Countable ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact435 fact275 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact437 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_dSpace
theorem fact438 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h748 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h749 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic19 _ _ _ fact437 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact439 : FirstCountableTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic3 _ _ fact434 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact440 : FirstCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact439 fact278 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact441 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic32 _ _ _ fact432 fact437 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact442 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact443 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h760 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic53 _ _ _ fact442 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact444 : SecondCountableTopology ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact434 fact281 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact445 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact441 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact446 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h768 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h769 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic19 _ _ _ fact445 («conditional_rule.product-sober» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact447 : TopologyByExample.TDSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic5 _ _ _ fact432 fact433 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact448 : TopologyByExample.TDSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact447 fact284 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact449 : T0Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace)) :=
  propLogic25 _ _ _ fact432 fact283 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact450 : ¬(T1Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact437 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact451 : ¬(T1Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h780 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h781 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic19 _ _ _ fact450 («conditional_rule.product-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact452 : ¬(T2Space (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact450 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact453 : ¬(T2Space ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h786 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic19 _ _ _ fact452 («conditional_rule.product-t2» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact454 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h790 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic30 _ _ _ _ _ fact441 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact455 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  (by
    let X := Set.Icc (0 : ℚ) 1
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact456 : PreirreducibleSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact455 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact457 : ¬(TopologicalSpace.NoetherianSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) := TopologyByExample.DomainTheorySeedValues.closedRayBoundedRationals_not_noetherianSpace
theorem fact458 : ¬(IndiscreteTopology (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact457 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact459 : ¬(RegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic38 _ _ _ fact456 fact458 (fun _ _ ↦ «conditional_rule.hyperconnected-regular-implies-indiscrete» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact460 : ¬(CompletelyRegularSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact459 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact461 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))))
theorem fact462 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) × (TopologyByExample.NonCoherentAlexandrovSpace))) :=
  have _h805 : Nonempty (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1)) := condition426
  have _h806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition427
  propLogic19 _ _ _ fact461 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet (Set.Icc (0 : ℚ) 1))) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
theorem fact463 : T1Space TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact464 : ¬(ZeroDimensionalSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_zeroDimensionalSpace
theorem fact465 : ¬(DiscreteTopology TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact464 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact466 : ¬(AlexandrovDiscrete TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic42 _ _ _ fact463 fact465 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.CantorTwoOriginsSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition467 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := by
  have h814 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  have h815 : Nonempty TopologyByExample.OmegaOne := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h814
    exact (⟨h_has_bot.choose⟩))
  let : Nonempty TopologyByExample.OmegaOne := h815
  have h813 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h814
    let h_nonempty := h815
    exact (inferInstance))
  exact h813
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition468 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h817 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h817
theorem fact469 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h816 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h818 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact466 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact470 : ¬(TopologyByExample.CSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_cSpace
theorem fact471 : ¬(TopologyByExample.BSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic0 _ _ fact470 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact472 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h823 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h824 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact471 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact473 : BaireSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h828 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_countable_bounded := h828
    exact (TopologyByExample.ClosedRayTopologies.baireSpace h_countable_bounded))
theorem fact474 : PrespectralSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact475 : LocallyCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact474 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact476 : TopologyByExample.SoberSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact477 : TopologyByExample.WellFilteredSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic4 _ _ fact476 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact478 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  have _h833 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h834 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic52 _ _ _ _ _ _ _ fact473 fact475 fact477 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact479 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h837 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h838 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact470 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact480 : ¬(TopologyByExample.CoherentSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_coherentSpace
theorem fact481 : ¬(TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h841 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h842 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic23 _ _ _ _ _ fact480 («conditional_rule.product-coherent-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact482 : CompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  have h846 : ∃ x : TopologyByExample.OmegaOne, IsBot x := ⟨⊥, isBot_bot⟩
  (by
    let X := TopologyByExample.OmegaOne
    let h_has_bot := h846
    exact (TopologyByExample.ClosedRayTopologies.compactSpace h_has_bot))
theorem fact483 : CompactSpace TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact484 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact482 fact483 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact485 : TopologicalSpace.NoetherianSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_noetherianSpace
theorem fact486 : PrespectralSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact487 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact486 fact474 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact488 : AlexandrovDiscrete (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact489 : LocallyCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact490 : TopologyByExample.CoreCompactSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact489 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact491 : TopologyByExample.CoreCompactSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact475 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact492 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact490 fact491 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact493 : ¬(Countable TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_countable
theorem fact494 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h862 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h863 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact493 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact495 : ¬(TopologyByExample.DSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_dSpace
theorem fact496 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h866 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h867 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic19 _ _ _ fact495 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact497 : ¬(Finite TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact493 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact498 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h872 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h873 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact497 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact499 : FirstCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact488 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact500 : SecondCountableTopology TopologyByExample.CantorTwoOriginsSpace := inferInstance
theorem fact501 : FirstCountableTopology TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact500 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact502 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact499 fact501 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact503 : ¬(TopologyByExample.KCSpace TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact480 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact504 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h884 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h885 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic80 _ _ _ fact503 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact505 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact489 fact475 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact506 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_noetherianSpace
theorem fact507 : ¬(TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h890 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h891 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact506 («conditional_rule.product-noetherian» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact508 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.CantorTwoOriginsSpace) := TopologyByExample.CantorTwoOriginsSpace.not_scottTopologySpace
theorem fact509 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h894 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h895 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic60 _ _ _ _ _ fact508 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact510 : ¬(TopologicalSpace.SeparableSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  have h900 : NoMaxOrder TopologyByExample.OmegaOne := inferInstance
  let : NoMaxOrder TopologyByExample.OmegaOne := h900
  have h901 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → BddAbove s := fun _ hs ↦ TopologyByExample.OmegaOne.bddAbove_of_countable hs
  (by
    let X := TopologyByExample.OmegaOne
    let h_no_top := h900
    let h_countable_bounded := h901
    exact (TopologyByExample.ClosedRayTopologies.not_separableSpace h_countable_bounded))
theorem fact511 : ¬(SecondCountableTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact512 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h903 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic11 _ _ fact511 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact513 : T0Space (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (inferInstance))
theorem fact514 : ¬(TopologyByExample.WellFilteredSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic32 _ _ _ fact513 fact495 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact515 : ¬(TopologyByExample.SoberSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact516 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h911 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h912 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic19 _ _ _ fact515 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact517 : TopologyByExample.TDSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic5 _ _ _ fact513 fact488 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact518 : TopologyByExample.TDSpace TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact463 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact519 : TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact517 fact518 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact520 : T0Space TopologyByExample.CantorTwoOriginsSpace :=
  propLogic3 _ _ fact463 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact521 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace)) :=
  propLogic25 _ _ _ fact513 fact520 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact522 : ¬(T1Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact495 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact523 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h927 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h928 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic19 _ _ _ fact522 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact524 : ¬(T2Space TopologyByExample.CantorTwoOriginsSpace) :=
  propLogic1 _ _ fact503 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact525 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h933 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h934 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact524 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact526 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h937 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h938 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic30 _ _ _ _ _ fact514 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact527 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.CantorTwoOriginsSpace))) :=
  have _h941 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h942 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition468
  propLogic29 _ _ _ fact464 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
theorem fact528 : ¬(FirstCountableTopology TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_firstCountableTopology
theorem fact529 : ¬(AlexandrovDiscrete TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact528 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition530 : Nonempty TopologyByExample.SpecRealSpace := by
  have h948 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h948
theorem fact531 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h947 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h949 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact529 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact532 : ¬(TopologyByExample.CSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_cSpace
theorem fact533 : ¬(TopologyByExample.BSpace TopologyByExample.SpecRealSpace) :=
  propLogic0 _ _ fact532 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact534 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h954 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h955 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact533 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact535 : TopologicalSpace.NoetherianSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instNoetherianSpace
theorem fact536 : PrespectralSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)))
theorem fact537 : LocallyCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact536 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact538 : TopologyByExample.SoberSpace TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instSoberSpace
theorem fact539 : TopologyByExample.WellFilteredSpace TopologyByExample.SpecRealSpace :=
  propLogic4 _ _ fact538 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.SpecRealSpace)))
theorem fact540 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  have _h964 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h965 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic52 _ _ _ _ _ _ _ fact473 fact537 fact539 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact541 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h968 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h969 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact532 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact542 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact485 fact535 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact543 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact542 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))))
theorem fact544 : CompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact545 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact482 fact544 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact546 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact486 fact536 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact547 : TopologyByExample.CoreCompactSpace TopologyByExample.SpecRealSpace :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.SpecRealSpace)))
theorem fact548 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact490 fact547 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact549 : ¬(Countable (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact510 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact550 : ¬(Countable ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h988 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h989 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact549 («conditional_rule.product-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact551 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h992 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h993 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact495 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact552 : ¬(TopologyByExample.ScottTopologySpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) := TopologyByExample.DomainTheorySeedValues.closedRayOmegaOne_not_scottTopologySpace
theorem fact553 : ¬(Finite (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact552 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact554 : ¬(Finite ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h998 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h999 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact553 («conditional_rule.product-finite» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact555 : ¬(FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1002 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  propLogic11 _ _ fact528 («conditional_rule.product-first-countable-second-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact556 : ¬(TopologyByExample.KCSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact514 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact557 : ¬(TopologyByExample.KCSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1007 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1008 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic53 _ _ _ fact556 («conditional_rule.product-kc-space-factors» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact558 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact489 fact537 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact559 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1013 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1014 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic30 _ _ _ _ _ fact552 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact560 : ¬(SecondCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1017 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic11 _ _ fact511 («conditional_rule.product-second-countable-first-factor» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact561 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1020 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1021 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact515 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact562 : ¬(TopologyByExample.TDSpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_tdSpace
theorem fact563 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1024 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1025 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact562 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact564 : T0Space TopologyByExample.SpecRealSpace := TopologyByExample.SpecRealSpace.instT0Space
theorem fact565 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact513 fact564 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact566 : ¬(T1Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1030 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1031 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact522 («conditional_rule.product-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact567 : ¬(T2Space (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact522 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact568 : ¬(T2Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1036 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1037 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact567 («conditional_rule.product-t2» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact569 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1040 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1041 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic30 _ _ _ _ _ fact514 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact570 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  (by
    let X := TopologyByExample.OmegaOne
    exact (TopologyByExample.ClosedRayTopologies.hereditarilyConnectedSpace))
theorem fact571 : PreirreducibleSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact570 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact572 : TopologyByExample.StronglyConnectedSpace (Topology.WithUpperSet TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact571 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact573 : ¬(IndiscreteTopology (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact574 : ¬(CompletelyRegularSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic9 _ _ _ fact572 fact573 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact575 : ¬(ZeroDimensionalSpace (Topology.WithUpperSet TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact574 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)))
theorem fact576 : ¬(ZeroDimensionalSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.SpecRealSpace))) :=
  have _h1055 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1056 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact575 («conditional_rule.product-zero-dimensional» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact577 : T0Space TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instT0Space
theorem fact578 : ¬(TopologyByExample.TDSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_tdSpace
theorem fact579 : ¬(AlexandrovDiscrete TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic9 _ _ _ fact577 fact578 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition580 : Nonempty TopologyByExample.TwoChainsTopScottSpace := by
  have h1062 : Nonempty TopologyByExample.TwoChainsTopScottSpace := inferInstance
  exact h1062
theorem fact581 : ¬(AlexandrovDiscrete ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1061 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1063 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic29 _ _ _ fact579 («conditional_rule.product-alexandrov» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact582 : ¬(TopologyByExample.CSpace TopologyByExample.TwoChainsTopScottSpace) := TopologyByExample.TwoChainsTopScottSpace.not_cSpace
theorem fact583 : ¬(TopologyByExample.BSpace TopologyByExample.TwoChainsTopScottSpace) :=
  propLogic0 _ _ fact582 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact584 : ¬(TopologyByExample.BSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1068 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1069 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic29 _ _ _ fact583 («conditional_rule.product-b-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact585 : TopologicalSpace.NoetherianSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instNoetherianSpace
theorem fact586 : PrespectralSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact585 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact587 : LocallyCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact586 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact588 : TopologyByExample.SoberSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSoberSpace
theorem fact589 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic4 _ _ fact588 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact590 : BaireSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  have _h1078 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1079 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic52 _ _ _ _ _ _ _ fact473 fact587 fact589 («conditional_rule.product-baire-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact591 : ¬(TopologyByExample.CSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1082 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1083 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic29 _ _ _ fact582 («conditional_rule.product-c-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact592 : TopologicalSpace.NoetherianSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact485 fact585 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact593 : TopologyByExample.CoherentSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic3 _ _ fact592 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))))
theorem fact594 : CompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact585 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact595 : CompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact482 fact594 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact596 : PrespectralSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact486 fact586 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact597 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact587 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact598 : TopologyByExample.CoreCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact490 fact597 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact599 : ¬(TopologyByExample.DSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1100 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1101 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic19 _ _ _ fact495 («conditional_rule.product-d-space» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact600 : SecondCountableTopology TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instSecondCountableTopology
theorem fact601 : FirstCountableTopology TopologyByExample.TwoChainsTopScottSpace :=
  propLogic3 _ _ fact600 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact602 : FirstCountableTopology ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact499 fact601 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact603 : LocallyCompactSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact489 fact587 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact604 : ¬(TopologyByExample.ScottTopologySpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1110 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1111 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic30 _ _ _ _ _ fact552 («conditional_rule.product-scott-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact605 : ¬(TopologyByExample.SoberSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1114 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1115 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic19 _ _ _ fact515 («conditional_rule.product-sober» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact606 : ¬(TopologyByExample.TDSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1118 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1119 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic29 _ _ _ fact578 («conditional_rule.product-t-d» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact607 : T0Space ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic25 _ _ _ fact513 fact577 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact608 : ¬(TopologyByExample.WellFilteredSpace ((Topology.WithUpperSet TopologyByExample.OmegaOne) × (TopologyByExample.TwoChainsTopScottSpace))) :=
  have _h1124 : Nonempty (Topology.WithUpperSet TopologyByExample.OmegaOne) := condition467
  have _h1125 : Nonempty TopologyByExample.TwoChainsTopScottSpace := condition580
  propLogic30 _ _ _ _ _ fact514 («conditional_rule.product-well-filtered-transfers» (X := (Topology.WithUpperSet TopologyByExample.OmegaOne)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact609 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1128 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1129 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact59 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact610 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1132 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1133 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact65 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact611 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1136 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1137 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic51 _ _ _ _ _ _ _ fact70 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact612 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1140 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1141 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact64 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact613 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact71 fact380 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact614 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic3 _ _ fact613 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
theorem fact615 : CompactSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact380 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatUpperSpace)))
theorem fact616 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact73 fact615 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact617 : PrespectralSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact380 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (TopologyByExample.NatUpperSpace)))
theorem fact618 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact74 fact617 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact619 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact81 fact388 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact620 : Countable ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact66 fact391 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact621 : ¬(TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1160 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1161 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic29 _ _ _ fact393 («conditional_rule.product-d-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact622 : FirstCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact623 : FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact88 fact622 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact624 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact80 fact387 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact625 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1170 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1171 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic30 _ _ _ _ _ fact91 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact626 : SecondCountableTopology TopologyByExample.NatUpperSpace :=
  propLogic39 _ _ _ fact391 fact622 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.NatUpperSpace)))
theorem fact627 : SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact87 fact626 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact628 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1178 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1179 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic19 _ _ _ fact63 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact629 : TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact90 fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact630 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)) :=
  propLogic25 _ _ _ fact92 fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact631 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) :=
  have _h1186 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1187 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic30 _ _ _ _ _ fact62 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact632 : ¬(AlexandrovDiscrete ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1190 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1191 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact59 («conditional_rule.product-alexandrov» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact633 : ¬(TopologyByExample.BSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1194 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1195 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact65 («conditional_rule.product-b-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact634 : ¬(BaireSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1198 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1199 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic51 _ _ _ _ _ _ _ fact70 («conditional_rule.product-baire-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact635 : ¬(TopologyByExample.CSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1202 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1203 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact64 («conditional_rule.product-c-space» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact636 : TopologicalSpace.NoetherianSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact71 fact535 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact637 : TopologyByExample.CoherentSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact636 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))))
theorem fact638 : CompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact73 fact544 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact639 : PrespectralSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact74 fact536 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact640 : TopologyByExample.CoreCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact81 fact547 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact641 : ¬(Countable TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_countable
theorem fact642 : ¬(Countable ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1216 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1217 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact641 («conditional_rule.product-countable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact643 : TopologyByExample.DSpace TopologyByExample.SpecRealSpace :=
  propLogic25 _ _ _ fact564 fact539 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.SpecRealSpace)))
theorem fact644 : TopologyByExample.DSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact61 fact643 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact645 : ¬(Finite ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1224 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1225 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact86 («conditional_rule.product-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact646 : ¬(FirstCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1228 : Nonempty (CofiniteTopology ℕ) := condition69
  propLogic11 _ _ fact528 («conditional_rule.product-first-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact647 : ¬(TopologyByExample.KCSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1231 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1232 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic53 _ _ _ fact89 («conditional_rule.product-kc-space-factors» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact648 : LocallyCompactSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact80 fact537 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact649 : ¬(TopologyByExample.ScottTopologySpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1237 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1238 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic30 _ _ _ _ _ fact91 («conditional_rule.product-scott-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact650 : ¬(SecondCountableTopology TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact528 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.SpecRealSpace)))
theorem fact651 : ¬(SecondCountableTopology ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1243 : Nonempty (CofiniteTopology ℕ) := condition69
  propLogic11 _ _ fact650 («conditional_rule.product-second-countable-second-factor» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact652 : ¬(TopologyByExample.SoberSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1246 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1247 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact63 («conditional_rule.product-sober» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact653 : ¬(TopologyByExample.TDSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1250 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1251 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact562 («conditional_rule.product-t-d» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact654 : T0Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact92 fact564 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact655 : ¬(T1Space TopologyByExample.SpecRealSpace) :=
  propLogic1 _ _ fact562 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.SpecRealSpace)))
theorem fact656 : ¬(T1Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1258 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1259 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact655 («conditional_rule.product-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact657 : ¬(T2Space ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1262 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1263 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact93 («conditional_rule.product-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact658 : ¬(TopologyByExample.WellFilteredSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1266 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1267 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic30 _ _ _ _ _ fact62 («conditional_rule.product-well-filtered-transfers» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact659 : ¬(ZeroDimensionalSpace ((CofiniteTopology ℕ) × (TopologyByExample.SpecRealSpace))) :=
  have _h1270 : Nonempty (CofiniteTopology ℕ) := condition69
  have _h1271 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact95 («conditional_rule.product-zero-dimensional» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact660 : ¬(AlexandrovDiscrete ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1274 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1275 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact529 («conditional_rule.product-alexandrov» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact661 : ¬(TopologyByExample.BSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1278 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1279 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact533 («conditional_rule.product-b-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact662 : ¬(BaireSpace TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_baireSpace
theorem fact663 : ¬(BaireSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1282 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1283 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic51 _ _ _ _ _ _ _ fact662 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact664 : ¬(TopologyByExample.CSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1286 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1287 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact532 («conditional_rule.product-c-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact665 : TopologicalSpace.NoetherianSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact380 fact535 (fun _ _ ↦ «conditional_rule.product-noetherian.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact666 : TopologyByExample.CoherentSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic3 _ _ fact665 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))))
theorem fact667 : CompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact615 fact544 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact668 : PrespectralSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact617 fact536 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact669 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact388 fact547 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact670 : ¬(Countable ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1300 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1301 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact641 («conditional_rule.product-countable» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact671 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1304 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1305 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact393 («conditional_rule.product-d-space» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact672 : ¬(Finite TopologyByExample.NatUpperSpace) := TopologyByExample.NatUpperSpace.not_finite
theorem fact673 : ¬(Finite ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1308 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1309 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact672 («conditional_rule.product-finite» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact674 : ¬(FirstCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1312 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic11 _ _ fact528 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact675 : ¬(TopologyByExample.KCSpace TopologyByExample.NatUpperSpace) :=
  propLogic10 _ _ _ fact380 fact672 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatUpperSpace)))
theorem fact676 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1317 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1318 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic53 _ _ _ fact675 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact677 : LocallyCompactSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact387 fact537 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact678 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.SpecRealSpace) := TopologyByExample.SpecRealSpace.not_scottTopologySpace
theorem fact679 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1323 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1324 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic60 _ _ _ _ _ fact678 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact680 : ¬(SecondCountableTopology ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1327 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic11 _ _ fact650 («conditional_rule.product-second-countable-second-factor» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact681 : ¬(TopologyByExample.WellFilteredSpace TopologyByExample.NatUpperSpace) :=
  propLogic32 _ _ _ fact410 fact393 (fun _ _ ↦ «conditional_rule.well-filtered-t0-implies-d-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact682 : ¬(TopologyByExample.SoberSpace TopologyByExample.NatUpperSpace) :=
  propLogic0 _ _ fact681 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatUpperSpace)))
theorem fact683 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1334 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1335 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact682 («conditional_rule.product-sober» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact684 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1338 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1339 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic29 _ _ _ fact562 («conditional_rule.product-t-d» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact685 : T0Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace)) :=
  propLogic25 _ _ _ fact410 fact564 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact686 : ¬(T1Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1344 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1345 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact415 («conditional_rule.product-t1» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact687 : ¬(T2Space TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact415 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatUpperSpace)))
theorem fact688 : ¬(T2Space ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1350 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1351 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact687 («conditional_rule.product-t2» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact689 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1354 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1355 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic30 _ _ _ _ _ fact681 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact690 : ¬(TotallySeparatedSpace TopologyByExample.NatUpperSpace) :=
  propLogic1 _ _ fact687 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatUpperSpace)))
theorem fact691 : ¬(ZeroDimensionalSpace TopologyByExample.NatUpperSpace) :=
  propLogic6 _ _ _ fact410 fact690 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatUpperSpace)))
theorem fact692 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatUpperSpace) × (TopologyByExample.SpecRealSpace))) :=
  have _h1362 : Nonempty TopologyByExample.NatUpperSpace := condition371
  have _h1363 : Nonempty TopologyByExample.SpecRealSpace := condition530
  propLogic19 _ _ _ fact691 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.NatUpperSpace)) (Y := (TopologyByExample.SpecRealSpace)))
theorem fact693 : ¬(PrespectralSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_prespectralSpace
theorem fact694 : ¬(TopologyByExample.BSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact693 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.Telophase)))
theorem fact695 : ¬(AlexandrovDiscrete TopologyByExample.Telophase) :=
  propLogic0 _ _ fact694 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.Telophase)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition696 : Nonempty TopologyByExample.Telophase := by
  have h1370 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h1370
theorem fact697 : ¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1371 : Nonempty TopologyByExample.Telophase := condition696
  have _h1372 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic24 _ _ _ fact695 («conditional_rule.product-alexandrov» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact698 : ¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1375 : Nonempty TopologyByExample.Telophase := condition696
  have _h1376 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic24 _ _ _ fact694 («conditional_rule.product-b-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact699 : ¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1379 : Nonempty TopologyByExample.Telophase := condition696
  have _h1380 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic64 _ _ _ _ _ _ _ fact662 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact700 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact701 : TopologyByExample.TDSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact700 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.Telophase)))
theorem fact702 : ¬(TopologyByExample.CSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact701 fact695 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact703 : ¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1387 : Nonempty TopologyByExample.Telophase := condition696
  have _h1388 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic24 _ _ _ fact702 («conditional_rule.product-c-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact704 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact705 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1391 : Nonempty TopologyByExample.Telophase := condition696
  have _h1392 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic62 _ _ _ _ _ fact704 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact706 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact707 : CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact706 fact615 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact708 : ¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1397 : Nonempty TopologyByExample.Telophase := condition696
  have _h1398 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic24 _ _ _ fact693 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact709 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact710 : TopologyByExample.CoreCompactSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact709 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.Telophase)))
theorem fact711 : TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact710 fact388 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact712 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact713 : PreconnectedSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact712 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.Telophase)))
theorem fact714 : ¬(TopologyByExample.StronglyConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_stronglyConnectedSpace
theorem fact715 : ¬(Countable TopologyByExample.Telophase) :=
  propLogic54 _ _ _ fact713 fact714 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.Telophase)))
theorem fact716 : ¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1409 : Nonempty TopologyByExample.Telophase := condition696
  have _h1410 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic24 _ _ _ fact715 («conditional_rule.product-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact717 : ¬(TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1413 : Nonempty TopologyByExample.Telophase := condition696
  have _h1414 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic20 _ _ _ fact393 («conditional_rule.product-d-space» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact718 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact719 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic3 _ _ fact718 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact720 : FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact719 fact622 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact721 : ¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1421 : Nonempty TopologyByExample.Telophase := condition696
  have _h1422 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic63 _ _ _ fact675 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact722 : LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact709 fact387 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact723 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact701 fact695 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.Telophase)))
theorem fact724 : ¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1429 : Nonempty TopologyByExample.Telophase := condition696
  have _h1430 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic65 _ _ _ _ _ fact723 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact725 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1433 : Nonempty TopologyByExample.Telophase := condition696
  have _h1434 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic20 _ _ _ fact682 («conditional_rule.product-sober» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact726 : TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact701 fact411 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact727 : T0Space TopologyByExample.Telophase :=
  propLogic3 _ _ fact700 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.Telophase)))
theorem fact728 : T0Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)) :=
  propLogic49 _ _ _ fact727 fact410 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact729 : ¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1443 : Nonempty TopologyByExample.Telophase := condition696
  have _h1444 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic20 _ _ _ fact415 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact730 : ¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1447 : Nonempty TopologyByExample.Telophase := condition696
  have _h1448 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic20 _ _ _ fact687 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact731 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) :=
  have _h1451 : Nonempty TopologyByExample.Telophase := condition696
  have _h1452 : Nonempty TopologyByExample.NatUpperSpace := condition371
  propLogic66 _ _ _ _ _ fact681 («conditional_rule.product-well-filtered-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact732 : ¬(DiscreteTopology (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic0 _ _ fact34 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact733 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  (by
    let X := Icc (0 : ℚ) 1
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact734 : LocallyPathConnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1)) :=
  propLogic4 _ _ fact733 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-locally-path-connected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact735 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic40 _ _ _ fact734 fact732 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact736 : ¬(T1Space (Topology.WithUpper (Icc (0 : ℚ) 1))) :=
  propLogic54 _ _ _ fact29 fact735 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (Topology.WithUpper (Icc (0 : ℚ) 1))))
theorem fact737 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact738 : TopologicalSpace.IsCompletelyMetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact739 : BaireSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact738 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (WithDiscreteTopology ℝ)))
theorem fact740 : BaireSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic26 _ _ _ fact739 fact244 («conditional_rule.sum-baire» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact741 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h1473 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1473
  have h1474 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1473
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h1474
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1473
    let h_infinite := h1474
    exact (Infinite.not_finite))
theorem fact742 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact737 fact741 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact743 : ¬(CompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact742 («conditional_rule.sum-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact744 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact745 : RegularSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact744 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (WithDiscreteTopology ℝ)))
theorem fact746 : WeaklyLocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact747 : LocallyCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic25 _ _ _ fact745 fact746 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact748 : TopologyByExample.CoreCompactSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact747 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact749 : TopologyByExample.CoreCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic26 _ _ _ fact748 fact251 («conditional_rule.sum-core-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact750 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h1491 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h1491
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h1491
    exact (not_countable))
theorem fact751 : ¬(Countable ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact750 («conditional_rule.sum-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact752 : ¬(TopologyByExample.DSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact753 : ¬(Finite ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact741 («conditional_rule.sum-finite» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact754 : ¬(TopologyByExample.KCSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact256 («conditional_rule.sum-kc-space» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact755 : LocallyCompactSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic26 _ _ _ fact747 fact250 («conditional_rule.sum-locally-compact» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact756 : ¬(TopologicalSpace.NoetherianSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ fact742 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact757 : ¬(TopologicalSpace.NoetherianSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact756 («conditional_rule.sum-noetherian» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact758 : LocallyConnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact759 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact760 : AlexandrovDiscrete (WithDiscreteTopology ℝ) :=
  propLogic25 _ _ _ fact758 fact759 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (WithDiscreteTopology ℝ)))
theorem fact761 : TopologyByExample.BSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact760 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (WithDiscreteTopology ℝ)))
theorem fact762 : TopologyByExample.CSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact761 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (WithDiscreteTopology ℝ)))
theorem fact763 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact744 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact764 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact763 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact765 : TopologyByExample.DSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact764 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (WithDiscreteTopology ℝ)))
theorem fact766 : TopologyByExample.ScottTopologySpace (WithDiscreteTopology ℝ) :=
  propLogic39 _ _ _ fact762 fact765 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (WithDiscreteTopology ℝ)))
theorem fact767 : TopologyByExample.ScottTopologySpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic26 _ _ _ fact766 fact257 («conditional_rule.sum-scott» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact768 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact737 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact769 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact768 fact750 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact770 : ¬(SecondCountableTopology ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic24 _ _ _ fact769 («conditional_rule.sum-second-countable» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact771 : ¬(TopologyByExample.SoberSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact261 («conditional_rule.sum-sober» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact772 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact768 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact773 : T0Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) :=
  propLogic26 _ _ _ fact772 fact259 («conditional_rule.sum-t0» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact774 : ¬(T1Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact263 («conditional_rule.sum-t1» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact775 : ¬(T2Space ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact264 («conditional_rule.sum-t2» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact776 : ¬(TopologyByExample.WellFilteredSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact260 («conditional_rule.sum-well-filtered» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact777 : ¬(ZeroDimensionalSpace ((WithDiscreteTopology ℝ) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) :=
  propLogic20 _ _ _ fact266 («conditional_rule.sum-zero-dimensional» (X := (WithDiscreteTopology ℝ)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
theorem fact778 : ¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact579 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact779 : ¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact583 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact780 : TopologyByExample.ScatteredSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.scatteredSpace
theorem fact781 : BaireSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact780 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.KhalimskyLine)))
theorem fact782 : BaireSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instBaireSpace
theorem fact783 : BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact781 fact782 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact784 : ¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact582 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact785 : ¬(∀ s : Set TopologyByExample.KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s)) := TopologyByExample.KhalimskyLine.not_limitPointCompact
theorem fact786 : ¬(CountablyCompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact785 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact787 : ¬(CompactSpace TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact786 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact788 : ¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact787 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact789 : AlexandrovDiscrete TopologyByExample.KhalimskyLine := inferInstance
theorem fact790 : TopologyByExample.BSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact791 : PrespectralSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact790 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
theorem fact792 : PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact791 fact586 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact793 : LocallyCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact794 : TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine :=
  propLogic3 _ _ fact793 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact795 : TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact794 fact597 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact796 : ¬(Finite TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact797 : ¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact796 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact798 : FirstCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact789 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact799 : FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact798 fact601 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact800 : PreconnectedSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.preconnectedSpace
theorem fact801 : ¬(TopologyByExample.UltraconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact785 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact802 : ¬(IndiscreteTopology TopologyByExample.KhalimskyLine) :=
  propLogic0 _ _ fact801 (fun _ ↦ «conditional_rule.indiscrete-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact803 : ¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact800 fact802 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.KhalimskyLine)))
theorem fact804 : ¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine) :=
  propLogic71 _ _ _ fact791 fact803 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
theorem fact805 : ¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact804 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact806 : LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact793 fact587 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact807 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact787 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KhalimskyLine)))
theorem fact808 : ¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact807 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact809 : TopologyByExample.CSpace TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact790 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KhalimskyLine)))
theorem fact810 : TopologyByExample.DSpace TopologyByExample.KhalimskyLine := TopologyByExample.DomainTheorySeedValues.khalimskyLine_dSpace
theorem fact811 : TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine :=
  propLogic39 _ _ _ fact809 fact810 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.KhalimskyLine)))
theorem fact812 : TopologyByExample.ScottTopologySpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instScottTopologySpace
theorem fact813 : TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact811 fact812 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact814 : Countable TopologyByExample.KhalimskyLine := inferInstance
theorem fact815 : SecondCountableTopology TopologyByExample.KhalimskyLine :=
  propLogic39 _ _ _ fact814 fact798 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KhalimskyLine)))
theorem fact816 : SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact815 fact600 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact817 : ¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic29 _ _ _ fact578 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact818 : T0Space TopologyByExample.KhalimskyLine :=
  propLogic4 _ _ fact780 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.KhalimskyLine)))
theorem fact819 : T0Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace)) :=
  propLogic70 _ _ _ fact818 fact577 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact820 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.KhalimskyLine) := TopologyByExample.KhalimskyLine.not_biconnected
theorem fact821 : ¬(Subsingleton TopologyByExample.KhalimskyLine) :=
  propLogic1 _ _ fact820 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact822 : ¬(TotallyDisconnectedSpace TopologyByExample.KhalimskyLine) :=
  propLogic38 _ _ _ fact800 fact821 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-subsingleton» (X := (TopologyByExample.KhalimskyLine)))
theorem fact823 : ¬(T1Space TopologyByExample.KhalimskyLine) :=
  propLogic54 _ _ _ fact780 fact822 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact824 : ¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact823 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact825 : ParacompactSpace TopologyByExample.KhalimskyLine := TopologyByExample.KhalimskyLine.paracompactSpace
theorem fact826 : TopologyByExample.StronglyConnectedSpace TopologyByExample.KhalimskyLine :=
  propLogic39 _ _ _ fact800 fact814 (fun _ _ ↦ «conditional_rule.connected-countable-implies-strongly-connected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact827 : ¬(NormalSpace TopologyByExample.KhalimskyLine) :=
  propLogic33 _ _ _ fact826 fact801 (fun _ _ ↦ «conditional_rule.normal-strongly-connected-implies-ultraconnected» (X := (TopologyByExample.KhalimskyLine)))
theorem fact828 : ¬(T2Space TopologyByExample.KhalimskyLine) :=
  propLogic32 _ _ _ fact825 fact827 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.KhalimskyLine)))
theorem fact829 : ¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact828 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact830 : ¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.TwoChainsTopScottSpace))) :=
  propLogic19 _ _ _ fact803 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.TwoChainsTopScottSpace)))
theorem fact831 : T0Space TopologyByExample.NatTopScottSpace := inferInstance
theorem fact832 : ¬(TopologyByExample.TDSpace TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_tdSpace
theorem fact833 : ¬(AlexandrovDiscrete TopologyByExample.NatTopScottSpace) :=
  propLogic9 _ _ _ fact831 fact832 (fun _ _ ↦ «conditional_rule.alexandrov-t0-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact834 : ¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact833 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact835 : TopologyByExample.BSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact836 : TopologyByExample.BSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact386 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact837 : TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact835 fact836 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact838 : ¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact839 : TopologyByExample.CSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact835 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact840 : TopologyByExample.CSpace TopologyByExample.NatUpperSpace :=
  propLogic4 _ _ fact836 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.NatUpperSpace)))
theorem fact841 : TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact839 fact840 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact842 : TopologicalSpace.NoetherianSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact843 : TopologyByExample.CoherentSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact842 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact844 : TopologyByExample.CoherentSpace TopologyByExample.NatUpperSpace :=
  propLogic3 _ _ fact380 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.NatUpperSpace)))
theorem fact845 : TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact843 fact844 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact846 : CompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact842 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact847 : CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact846 fact615 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact848 : PrespectralSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact835 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact849 : PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact848 fact617 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact850 : LocallyCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact839 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact851 : TopologyByExample.CoreCompactSpace TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact850 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact852 : TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact851 fact388 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact853 : Countable TopologyByExample.NatTopScottSpace := inferInstance
theorem fact854 : Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact853 fact391 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact855 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact856 : SecondCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic47 _ _ _ fact853 fact839 (fun _ _ ↦ «conditional_rule.countable-c-space-implies-second-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact857 : FirstCountableTopology TopologyByExample.NatTopScottSpace :=
  propLogic3 _ _ fact856 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact858 : FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact857 fact622 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact859 : ¬(Finite TopologyByExample.NatTopScottSpace) := TopologyByExample.NatTopScottSpace.not_finite
theorem fact860 : ¬(TopologyByExample.KCSpace TopologyByExample.NatTopScottSpace) :=
  propLogic10 _ _ _ fact842 fact859 (fun _ _ ↦ «conditional_rule.noetherian-kc-implies-finite» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact861 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact860 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact862 : LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact850 fact387 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact863 : TopologyByExample.DSpace TopologyByExample.NatTopScottSpace := inferInstance
theorem fact864 : TopologyByExample.ScottTopologySpace TopologyByExample.NatTopScottSpace :=
  propLogic39 _ _ _ fact839 fact863 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact865 : TopologyByExample.ScottTopologySpace TopologyByExample.NatUpperSpace := inferInstance
theorem fact866 : TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact864 fact865 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact867 : SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact856 fact626 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact868 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact682 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact869 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact832 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact870 : T0Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic70 _ _ _ fact831 fact410 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact871 : ¬(T1Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact832 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact872 : ¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact871 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact873 : ¬(T2Space TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact871 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact874 : ¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact873 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact875 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic29 _ _ _ fact681 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact876 : ¬(TotallySeparatedSpace TopologyByExample.NatTopScottSpace) :=
  propLogic1 _ _ fact873 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact877 : ¬(ZeroDimensionalSpace TopologyByExample.NatTopScottSpace) :=
  propLogic6 _ _ _ fact831 fact876 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact878 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic19 _ _ _ fact877 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact879 : TopologyByExample.ScatteredSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.scatteredSpace
theorem fact880 : BaireSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact879 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact881 : TopologyByExample.SoberSpace TopologyByExample.NatTopScottSpace :=
  propLogic39 _ _ _ fact839 fact863 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.NatTopScottSpace)))
theorem fact882 : TopologyByExample.WellFilteredSpace TopologyByExample.NatTopScottSpace :=
  propLogic4 _ _ fact881 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.NatTopScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition883 : Nonempty TopologyByExample.PosetTwoZeros := by
  have h1719 : Nonempty TopologyByExample.PosetTwoZeros := inferInstance
  exact h1719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition884 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1721 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1721
theorem fact885 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  have _h1720 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1722 : Nonempty TopologyByExample.NatTopScottSpace := condition884
  propLogic61 _ _ _ _ _ _ _ fact880 fact850 fact882 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact886 : BaireSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic26 _ _ _ fact244 fact885 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact887 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact888 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1727 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1728 : Nonempty TopologyByExample.NatTopScottSpace := condition884
  propLogic62 _ _ _ _ _ fact887 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact889 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact888 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact890 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact891 : Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact890 fact853 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact892 : Countable ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic26 _ _ _ fact252 fact891 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact893 : ¬(TopologyByExample.DSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact253 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact894 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact895 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact896 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact895 fact857 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact897 : FirstCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic26 _ _ _ fact255 fact896 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact898 : ¬(TopologyByExample.KCSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact256 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact899 : SecondCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic39 _ _ _ fact890 fact895 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact900 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact899 fact856 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact901 : SecondCountableTopology ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic26 _ _ _ fact258 fact900 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact902 : ¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact261 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact903 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  have _h1755 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1756 : Nonempty TopologyByExample.NatTopScottSpace := condition884
  propLogic20 _ _ _ fact832 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact904 : ¬(TopologyByExample.TDSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic20 _ _ _ fact903 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact905 : T0Space TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact879 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact906 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)) :=
  propLogic49 _ _ _ fact905 fact831 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatTopScottSpace)))
theorem fact907 : T0Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))) :=
  propLogic26 _ _ _ fact259 fact906 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact908 : ¬(T1Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact263 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact909 : ¬(T2Space ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact264 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact910 : ¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact260 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact911 : ¬(ZeroDimensionalSpace ((TopologyByExample.NatTwoTopsAlexSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace)))) :=
  propLogic24 _ _ _ fact266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTwoTopsAlexSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.NatTopScottSpace))))
theorem fact912 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic24 _ _ _ fact887 («conditional_rule.sum-coherent» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact913 : Countable ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact890 fact391 («conditional_rule.sum-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact914 : ¬(TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace))) :=
  propLogic20 _ _ _ fact393 («conditional_rule.sum-d-space» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact915 : TopologyByExample.BSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact916 : TopologyByExample.CSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact917 : TopologyByExample.DSpace TopologyByExample.PosetTwoZeros := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_dSpace
theorem fact918 : TopologyByExample.ScottTopologySpace TopologyByExample.PosetTwoZeros :=
  propLogic39 _ _ _ fact916 fact917 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact919 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact918 fact865 («conditional_rule.sum-scott» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact920 : T0Space ((TopologyByExample.PosetTwoZeros) ⊕ (TopologyByExample.NatUpperSpace)) :=
  propLogic26 _ _ _ fact905 fact410 («conditional_rule.sum-t0» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.NatUpperSpace)))
theorem fact921 : T0Space TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact922 : SecondCountableTopology TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact923 : ¬(Countable TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_countable
theorem fact924 : ¬(AlexandrovDiscrete TopologyByExample.PowerNatScottSpace) :=
  propLogic46 _ _ _ _ fact921 fact922 fact923 (fun _ _ _ ↦ «conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := (TopologyByExample.PowerNatScottSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition925 : Nonempty TopologyByExample.PowerNatScottSpace := by
  have h1794 : Nonempty TopologyByExample.PowerNatScottSpace := inferInstance
  exact h1794
theorem fact926 : ¬(AlexandrovDiscrete ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1793 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1795 : Nonempty TopologyByExample.PowerNatScottSpace := condition925
  propLogic29 _ _ _ fact924 («conditional_rule.product-alexandrov» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact927 : ¬(AlexandrovDiscrete ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic21 _ _ _ fact926 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact928 : ¬(TopologyByExample.BSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic17 _ _ _ fact583 («conditional_rule.sum-b-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact929 : TopologyByExample.BSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact930 : TopologyByExample.CSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact929 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact931 : LocallyCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact930 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact932 : TopologyByExample.DSpace TopologyByExample.PowerNatScottSpace := inferInstance
theorem fact933 : TopologyByExample.SoberSpace TopologyByExample.PowerNatScottSpace :=
  propLogic39 _ _ _ fact930 fact932 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact934 : TopologyByExample.WellFilteredSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact933 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact935 : BaireSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  have _h1810 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1811 : Nonempty TopologyByExample.PowerNatScottSpace := condition925
  propLogic52 _ _ _ _ _ _ _ fact880 fact931 fact934 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact936 : BaireSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact782 fact935 («conditional_rule.sum-baire» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact937 : ¬(TopologyByExample.CSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic17 _ _ _ fact582 («conditional_rule.sum-c-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact938 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1818 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1819 : Nonempty TopologyByExample.PowerNatScottSpace := condition925
  propLogic69 _ _ _ _ _ fact887 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact939 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic21 _ _ _ fact938 («conditional_rule.sum-coherent» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact940 : PrespectralSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact941 : PrespectralSpace TopologyByExample.PowerNatScottSpace :=
  propLogic4 _ _ fact929 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact942 : PrespectralSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact940 fact941 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact943 : PrespectralSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact586 fact942 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact944 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact894 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact945 : TopologyByExample.CoreCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic3 _ _ fact944 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact946 : TopologyByExample.CoreCompactSpace TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact931 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact947 : TopologyByExample.CoreCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact945 fact946 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact948 : TopologyByExample.CoreCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact597 fact947 («conditional_rule.sum-core-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact949 : ¬(Countable ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1842 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1843 : Nonempty TopologyByExample.PowerNatScottSpace := condition925
  propLogic29 _ _ _ fact923 («conditional_rule.product-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact950 : ¬(Countable ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic21 _ _ _ fact949 («conditional_rule.sum-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact951 : TopologyByExample.DSpace TopologyByExample.TwoChainsTopScottSpace := TopologyByExample.TwoChainsTopScottSpace.instDSpace
theorem fact952 : TopologyByExample.DSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact917 fact932 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact953 : TopologyByExample.DSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact951 fact952 («conditional_rule.sum-d-space» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact954 : FirstCountableTopology TopologyByExample.PowerNatScottSpace :=
  propLogic3 _ _ fact922 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.PowerNatScottSpace)))
theorem fact955 : FirstCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact895 fact954 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact956 : FirstCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact601 fact955 («conditional_rule.sum-first-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact957 : LocallyCompactSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact944 fact931 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact958 : LocallyCompactSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact587 fact957 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact959 : TopologyByExample.CSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact916 fact930 (fun _ _ ↦ «conditional_rule.product-c-space.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact960 : TopologyByExample.ScottTopologySpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic39 _ _ _ fact959 fact952 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact961 : TopologyByExample.ScottTopologySpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact812 fact960 («conditional_rule.sum-scott» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact962 : SecondCountableTopology ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact899 fact922 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact963 : SecondCountableTopology ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact600 fact962 («conditional_rule.sum-second-countable» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact964 : TopologyByExample.SoberSpace TopologyByExample.PosetTwoZeros :=
  propLogic39 _ _ _ fact916 fact917 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-sober» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact965 : TopologyByExample.SoberSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact964 fact933 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact966 : TopologyByExample.SoberSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact588 fact965 («conditional_rule.sum-sober» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact967 : ¬(TopologyByExample.TDSpace TopologyByExample.PowerNatScottSpace) := TopologyByExample.PowerNatScottSpace.not_tdSpace
theorem fact968 : ¬(TopologyByExample.TDSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  have _h1878 : Nonempty TopologyByExample.PosetTwoZeros := condition883
  have _h1879 : Nonempty TopologyByExample.PowerNatScottSpace := condition925
  propLogic29 _ _ _ fact967 («conditional_rule.product-t-d» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact969 : ¬(TopologyByExample.TDSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)))) :=
  propLogic21 _ _ _ fact968 («conditional_rule.sum-t-d» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact970 : T0Space ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic25 _ _ _ fact905 fact921 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.PosetTwoZeros)) (Y := (TopologyByExample.PowerNatScottSpace)))
theorem fact971 : T0Space ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact577 fact970 («conditional_rule.sum-t0» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact972 : TopologyByExample.WellFilteredSpace ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace)) :=
  propLogic4 _ _ fact965 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact973 : TopologyByExample.WellFilteredSpace ((TopologyByExample.TwoChainsTopScottSpace) ⊕ ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))) :=
  propLogic27 _ _ _ fact589 fact972 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.TwoChainsTopScottSpace)) (Y := ((TopologyByExample.PosetTwoZeros) × (TopologyByExample.PowerNatScottSpace))))
theorem fact974 : T1Space TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instT1Space
theorem fact975 : ¬(ExtremallyDisconnected TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_extremallyDisconnected
theorem fact976 : ¬(DiscreteTopology TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact975 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact977 : ¬(AlexandrovDiscrete TopologyByExample.TwoLimitSequence) :=
  propLogic42 _ _ _ fact974 fact976 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact978 : TopologyByExample.TDSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact979 : ¬(TopologyByExample.CSpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact978 fact977 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact980 : ¬(TopologyByExample.BSpace TopologyByExample.TwoLimitSequence) :=
  propLogic0 _ _ fact979 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact981 : TopologyByExample.ScatteredSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instScatteredSpace
theorem fact982 : BaireSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact981 (fun _ ↦ «conditional_rule.scattered-implies-baire» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact983 : ¬(TopologyByExample.CoherentSpace TopologyByExample.TwoLimitSequence) := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_not_coherentSpace
theorem fact984 : CompactSpace TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.instCompactSpace
theorem fact985 : PrespectralSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_prespectralSpace
theorem fact986 : LocallyCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact985 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact987 : TopologyByExample.CoreCompactSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact986 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact988 : SecondCountableTopology TopologyByExample.TwoLimitSequence := TopologyByExample.TwoLimitSequence.secondCountableTopology
theorem fact989 : Countable TopologyByExample.TwoLimitSequence :=
  propLogic49 _ _ _ fact988 fact981 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact990 : TopologyByExample.DSpace TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact991 : FirstCountableTopology TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact988 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact992 : ¬(TopologyByExample.KCSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact993 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact983 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact994 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.TwoLimitSequence) :=
  propLogic10 _ _ _ fact978 fact977 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact995 : TopologyByExample.SoberSpace TopologyByExample.TwoLimitSequence := TopologyByExample.DomainTheorySeedValues.twoLimitSequence_soberSpace
theorem fact996 : T0Space TopologyByExample.TwoLimitSequence :=
  propLogic3 _ _ fact974 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact997 : ¬(T2Space TopologyByExample.TwoLimitSequence) := TopologyByExample.TwoLimitSequence.not_t2Space
theorem fact998 : ¬(TotallySeparatedSpace TopologyByExample.TwoLimitSequence) :=
  propLogic1 _ _ fact997 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact999 : TopologyByExample.WellFilteredSpace TopologyByExample.TwoLimitSequence :=
  propLogic4 _ _ fact995 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (TopologyByExample.TwoLimitSequence)))
theorem fact1000 : ¬(ZeroDimensionalSpace TopologyByExample.TwoLimitSequence) :=
  propLogic6 _ _ _ fact996 fact998 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.TwoLimitSequence)))
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses.Shared01
