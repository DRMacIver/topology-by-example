/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.WeakSeparation.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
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
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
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
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.PosetTwoZeros
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.VanDouwenCompact
public import TopologyByExample.Spaces.VanDouwenFrechet
public import TopologyByExample.Spaces.VanDouwenProperties
public import TopologyByExample.Spaces.VanDouwenTopology
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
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
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
public import TopologyByExample.Theorems.UltrafilterCardinalities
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact1 : T1Space TopologyByExample.ArensFort :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact2 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact3 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact4 : ¬(AlexandrovDiscrete TopologyByExample.ArensFort) :=
  propLogic2 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact5 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact6 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic3 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.ArensFort)))
theorem fact7 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact8 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact9 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic1 _ _ fact8 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact10 : HereditarilyLindelofSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensFort)))
theorem fact11 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact5 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact12 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact13 : TopologyByExample.WellFilteredSpace TopologyByExample.ArensFort :=
  propLogic4 _ _ fact12 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.ArensFort)))
theorem fact14 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic5 _ _ _ _ fact5 fact13 fact9 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact15 : RegularSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.instRegularSpace
theorem fact16 : PerfectlyNormalSpace TopologyByExample.ArensFort :=
  propLogic6 _ _ _ fact15 fact10 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensFort)))
theorem fact17 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact18 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic7 _ _ _ fact16 fact9 (fun _ _ ↦ «conditional_rule.weakly-locally-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensFort)))
theorem fact19 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact20 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact21 : T2Space ℕ :=
  propLogic4 _ _ fact20 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact22 : TopologyByExample.KCSpace ℕ :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact23 : TopologyByExample.CoherentSpace ℕ :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact24 : ¬(Finite ℕ) :=
  have h38 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h38
  (by
    let X := ℕ
    let h_infinite := h38
    exact (Infinite.not_finite))
theorem fact25 : ¬(CompactSpace ℕ) :=
  propLogic8 _ _ _ fact19 fact24 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact26 : Countable ℕ :=
  have h41 : Countable ℕ := inferInstance
  let : Countable ℕ := h41
  (by
    let X := ℕ
    let h_countable := h41
    exact (inferInstance))
theorem fact27 : LindelofSpace ℕ :=
  propLogic4 _ _ fact26 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact28 : ¬(CountablyCompactSpace ℕ) :=
  propLogic9 _ _ _ fact27 fact25 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact29 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact30 : SecondCountableTopology ℕ :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact31 : FirstCountableTopology ℕ :=
  propLogic0 _ _ fact30 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact32 : LocallyConnectedSpace ℕ :=
  propLogic4 _ _ fact19 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact33 : LocallyCompactSpace ℕ :=
  propLogic6 _ _ _ fact32 fact29 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact34 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact35 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact36 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact35 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact37 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact38 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact37 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact39 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
theorem fact40 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact41 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact42 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact43 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h64 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h63 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic10 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact42 fact36 h64
    exact h63
theorem fact44 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact43 fact40 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact45 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact36 fact34 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact46 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h71 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h70 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact42 h71
    exact h70
theorem fact47 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact48 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact46 fact47 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact49 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact48 fact47 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact50 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact51 : T1Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic13 _ _ fact50 («conditional_rule.countable-power-t1» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition52 : Nontrivial TopologyByExample.OmegaOne := by
  have h81 : Nontrivial TopologyByExample.OmegaOne := inferInstance
  exact h81
theorem fact53 : TopologyByExample.HasNontrivialConvergentSequence (ℕ → TopologyByExample.OmegaOne) :=
  have _h82 : Nontrivial TopologyByExample.OmegaOne := condition52
  propLogic14 _ («conditional_rule.countable-power-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)))
theorem fact54 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact53 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact55 : ¬(TopologyByExample.AnticompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic2 _ _ _ fact51 fact54 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact56 : T2Space (ℕ → TopologyByExample.OmegaOne) :=
  propLogic13 _ _ fact46 («conditional_rule.countable-power-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact57 : TopologyByExample.KCSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact58 : TopologyByExample.CoherentSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact59 : ¬(CompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic16 _ _ fact34 («conditional_rule.countable-power-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact60 : FirstCountableTopology (ℕ → TopologyByExample.OmegaOne) :=
  propLogic13 _ _ fact41 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.OmegaOne)))
theorem fact61 : FrechetUrysohnSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact62 : SequentialSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact61 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact63 : TopologyByExample.CountablyTightSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact64 : SeqCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic13 _ _ fact43 («conditional_rule.countable-power-sequentially-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact65 : CountablyCompactSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact66 : TopologyByExample.KCSquare (ℕ → TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact67 : ¬(WeaklyLocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic17 _ _ fact34 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact68 : ¬(LocallyCompactSpace (ℕ → TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact67 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact69 : TopologyByExample.UniqueSequentialLimitsSpace (ℕ → TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact57 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℕ → TopologyByExample.OmegaOne)))
theorem fact70 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact71 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact72 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact73 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
theorem fact74 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogic2 _ _ _ fact71 fact73 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact75 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact76 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic18 _ _ _ fact72 fact75 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact77 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact78 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
theorem fact79 : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
theorem fact80 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact81 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact80 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
theorem fact82 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic3 _ _ fact73 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact83 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic19 _ _ _ _ _ fact81 fact70 fact77 fact82 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
theorem fact84 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic20 _ _ fact83 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
theorem fact85 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact86 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact87 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact88 : T1Space (Ultrafilter ℕ) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact89 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic21 _ _ _ _ fact70 fact88 fact76 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact90 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic22 _ _ _ fact80 fact77 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact91 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic9 _ _ _ fact90 fact87 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact92 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
theorem fact93 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact94 : RegularSpace (Ultrafilter ℕ) :=
  propLogic12 _ _ _ fact77 fact93 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact95 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic12 _ _ _ fact94 fact93 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact96 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact97 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic23 _ _ _ fact85 fact96 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact98 : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic4 _ _ fact78 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
theorem fact99 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact100 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact101 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact102 : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact103 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact102 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact104 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact105 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h169 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h168 : T2Space TopologyByExample.LongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact104 h169
    exact h168
theorem fact106 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact107 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact106 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact108 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact109 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact110 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact107 fact109 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact111 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact112 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic26 _ _ _ fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact113 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact114 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact113 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact115 : SequentialSpace TopologyByExample.LongRay :=
  propLogic4 _ _ fact114 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact116 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact115 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact117 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h187 : Countable ℕ := inferInstance
  let : Countable ℕ := h187
  (by
    let X := ℕ
    let h_countable := h187
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact118 : TopologyByExample.HereditarilySeparableSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (CofiniteTopology ℕ)))
theorem fact119 : TopologyByExample.CountablyTightSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact118 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (CofiniteTopology ℕ)))
theorem fact120 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact116 fact119 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact121 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact122 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact123 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact124 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact125 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact122 fact124 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact126 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact127 : FrechetUrysohnSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (CofiniteTopology ℕ)))
theorem fact128 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact114 fact127 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact129 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact101 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact130 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h209 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h209
  (by
    let X := ℕ
    let h_infinite := h209
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact131 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact123 fact130 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact132 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact131 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact133 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact134 : RegularSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact105 fact133 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact135 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic12 _ _ _ fact134 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact136 : PrespectralSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (CofiniteTopology ℕ)))
theorem fact137 : LocallyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact136 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (CofiniteTopology ℕ)))
theorem fact138 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact135 fact137 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact139 : SequentialSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact127 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (CofiniteTopology ℕ)))
theorem fact140 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact115 fact139 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact141 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic28 _ _ _ fact126 fact130 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact142 : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact141 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact143 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact142 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact144 : T1Space TopologyByExample.LongRay :=
  propLogic0 _ _ fact105 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact145 : T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact144 fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact146 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact130 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact147 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact141 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact148 : ¬(TopologyByExample.CoherentSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.DomainTheorySeedValues.posetTwoZeros_not_coherentSpace
theorem fact149 : ¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact148 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact150 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic30 _ _ _ fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact151 : Countable TopologyByExample.PosetTwoZeros := inferInstance
theorem fact152 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact153 : TopologyByExample.CountablyTightSpace TopologyByExample.PosetTwoZeros :=
  propLogic0 _ _ fact152 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact154 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic31 _ _ _ fact116 fact153 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact155 : CompactSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.compactSpace
theorem fact156 : CountablyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact155 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact157 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic31 _ _ _ fact122 fact156 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact158 : AlexandrovDiscrete TopologyByExample.PosetTwoZeros := inferInstance
theorem fact159 : FirstCountableTopology TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.alexandrov-implies-first-countable» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact160 : FrechetUrysohnSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact159 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact161 : FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic31 _ _ _ fact114 fact160 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact162 : ¬(TopologyByExample.KCSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact163 : ¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact162 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact164 : ¬(TopologyByExample.KCSquare TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact165 : ¬(TopologyByExample.KCSquare ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact164 («conditional_rule.sum-kc-square» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact166 : LocallyCompactSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact158 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact167 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic31 _ _ _ fact135 fact166 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact168 : SequentialSpace TopologyByExample.PosetTwoZeros :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact169 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros)) :=
  propLogic31 _ _ _ fact115 fact168 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact170 : NormalSpace TopologyByExample.PosetTwoZeros := TopologyByExample.PosetTwoZeros.normalSpace
theorem fact171 : ¬(CompletelyNormalSpace TopologyByExample.PosetTwoZeros) := TopologyByExample.PosetTwoZeros.not_completelyNormalSpace
theorem fact172 : ¬(PerfectlyNormalSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact173 : ¬(T1Space TopologyByExample.PosetTwoZeros) :=
  propLogic32 _ _ _ _ fact151 fact170 fact172 (fun _ _ _ ↦ «conditional_rule.countable-t1-normal-implies-perfectly-normal» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact174 : ¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact173 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact175 : ¬(T2Space TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact176 : ¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact175 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact177 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.PosetTwoZeros) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.PosetTwoZeros)))
theorem fact178 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.PosetTwoZeros))) :=
  propLogic29 _ _ _ fact177 («conditional_rule.sum-unique-sequential-limits» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.PosetTwoZeros)))
theorem fact179 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact180 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact179 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact181 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact182 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact183 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact184 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact185 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact186 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact182 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact187 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic0 _ _ fact183 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact188 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact187 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact189 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic3 _ _ fact179 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact190 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic3 _ _ fact189 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact191 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact192 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact193 : SequentialSpace TopologyByExample.Telophase :=
  propLogic4 _ _ fact188 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact194 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic3 _ _ fact181 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact195 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic33 _ _ _ fact192 fact194 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact196 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic1 _ _ fact195 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact197 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact198 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic7 _ _ _ fact192 fact181 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact199 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic28 _ _ _ fact187 fact198 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
theorem fact200 : T1Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact201 : CompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact202 : WeaklyLocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact203 : ¬(FirstCountableTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_firstCountableTopology TopologyByExample.MADSlicing.labelledFamily
theorem fact204 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact205 : ¬(DiscreteTopology (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact206 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic34 _ _ _ _ fact200 fact202 fact205 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact207 : ¬(TopologyByExample.BiconnectedSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) := TopologyByExample.VanDouwen.not_biconnectedSpace TopologyByExample.MADSlicing.labelledFamily
theorem fact208 : TopologyByExample.KCSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := TopologyByExample.OpenProblemFrontierSpaces.vanDouwen_kcSpace
theorem fact209 : TopologyByExample.CoherentSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact210 : Countable (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact211 : FrechetUrysohnSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact212 : SequentialSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact213 : TopologyByExample.CountablyTightSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact214 : CountablyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact201 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact215 : PreirreducibleSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) := inferInstance
theorem fact216 : ¬(Subsingleton (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic3 _ _ fact207 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact217 : ¬(T2Space (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic28 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact218 : ¬(TopologyByExample.KCSquare (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic27 _ _ _ fact201 fact217 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact219 : TopologyByExample.WellFilteredSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact220 : ¬(LocallyCompactSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)) :=
  propLogic5 _ _ _ _ fact210 fact219 fact203 (fun _ _ _ ↦ «conditional_rule.countable-well-filtered-locally-compact-implies-first-countable» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
theorem fact221 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily) :=
  propLogic4 _ _ fact208 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.VanDouwen.Space TopologyByExample.MADSlicing.labelledFamily)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
