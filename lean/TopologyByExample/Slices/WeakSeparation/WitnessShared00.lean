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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace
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
public import TopologyByExample.Spaces.OddEven
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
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
public import TopologyByExample.Theorems.DispersionExamples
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
public import TopologyByExample.Theorems.OrderedOrbitCounts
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
public import TopologyByExample.Theorems.Realcompact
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
theorem fact0 : TopologyByExample.AnticompactSpace TopologyByExample.ArensFort := ⟨fun _ h ↦ TopologyByExample.ArensFort.finite_of_isCompact h⟩
theorem fact1 : Countable TopologyByExample.ArensFort := inferInstance
theorem fact2 : ¬(ExtremallyDisconnected TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_extremallyDisconnected
theorem fact3 : ¬(DiscreteTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.ArensFort)))
theorem fact4 : ¬(SequentialSpace TopologyByExample.ArensFort) := TopologyByExample.ArensFort.not_sequentialSpace
theorem fact5 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.ArensFort) :=
  propLogic1 _ _ _ fact1 fact4 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact6 : ¬(Finite TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.finite-implies-scott» (X := (TopologyByExample.ArensFort)))
theorem fact7 : ¬(FrechetUrysohnSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.ArensFort)))
theorem fact8 : ¬(FirstCountableTopology TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact7 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensFort)))
theorem fact9 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.ArensFort :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.ArensFort)))
theorem fact10 : T2Space TopologyByExample.ArensFort := TopologyByExample.ArensFort.instT2Space
theorem fact11 : TopologyByExample.KCSpace TopologyByExample.ArensFort :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensFort)))
theorem fact12 : T1Space TopologyByExample.ArensFort :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensFort)))
theorem fact13 : ¬(WeaklyLocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic4 _ _ _ _ fact0 fact12 fact3 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.ArensFort)))
theorem fact14 : ¬(LocallyCompactSpace TopologyByExample.ArensFort) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.ArensFort)))
theorem fact15 : TopologyByExample.ScatteredSpace TopologyByExample.ArensFort := TopologyByExample.ArensFort.scatteredSpace
theorem fact16 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact17 : LocallyConnectedSpace ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact18 : ZeroDimensionalSpace ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact19 : AlexandrovDiscrete ℕ :=
  propLogic5 _ _ _ fact17 fact18 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (ℕ)))
theorem fact20 : TopologyByExample.BSpace ℕ :=
  propLogic2 _ _ fact19 (fun _ ↦ «conditional_rule.alexandrov-implies-b-space» (X := (ℕ)))
theorem fact21 : TopologyByExample.CSpace ℕ :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (ℕ)))
theorem fact22 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic2 _ _ fact16 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact23 : T2Space ℕ :=
  propLogic2 _ _ fact22 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact24 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact25 : TopologyByExample.CoherentSpace ℕ :=
  propLogic3 _ _ fact24 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℕ)))
theorem fact26 : ¬(Finite ℕ) :=
  have h42 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h42
  (by
    let X := ℕ
    let h_infinite := h42
    exact (Infinite.not_finite))
theorem fact27 : ¬(CompactSpace ℕ) :=
  propLogic6 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact28 : Countable ℕ :=
  have h45 : Countable ℕ := inferInstance
  let : Countable ℕ := h45
  (by
    let X := ℕ
    let h_countable := h45
    exact (inferInstance))
theorem fact29 : LindelofSpace ℕ :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact30 : ¬(CountablyCompactSpace ℕ) :=
  propLogic7 _ _ _ fact29 fact27 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (ℕ)))
theorem fact31 : T1Space ℕ :=
  propLogic3 _ _ fact23 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact32 : TopologyByExample.DSpace ℕ :=
  propLogic3 _ _ fact31 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (ℕ)))
theorem fact33 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact34 : SecondCountableTopology ℕ :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact35 : FirstCountableTopology ℕ :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℕ)))
theorem fact36 : LocallyCompactSpace ℕ :=
  propLogic8 _ _ _ fact17 fact33 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact37 : TopologyByExample.ScottTopologySpace ℕ :=
  propLogic9 _ _ _ fact21 fact32 (fun _ _ ↦ «conditional_rule.c-space-d-space-implies-scott» (X := (ℕ)))
theorem fact38 : Finite Bool :=
  have h64 : Finite Bool := inferInstance
  let : Finite Bool := h64
  (by
    let X := Bool
    let h_finite := h64
    exact (inferInstance))
theorem fact39 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact40 : CompactSpace Bool :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact41 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact42 : TopologyByExample.CWComplexSpace Bool :=
  propLogic3 _ _ fact41 (fun _ ↦ «conditional_rule.discrete-implies-cw-complex» (X := (Bool)))
theorem fact43 : SequentialSpace Bool :=
  propLogic2 _ _ fact42 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (Bool)))
theorem fact44 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (Bool)))
theorem fact45 : CountablyCompactSpace Bool :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact46 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact47 : SecondCountableTopology Bool :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact48 : FirstCountableTopology Bool :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact49 : FrechetUrysohnSpace Bool :=
  propLogic2 _ _ fact48 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact50 : LocallyCompactSpace Bool :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact51 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact52 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact53 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact54 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h92 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h92
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h92
    exact (not_subsingleton X))
theorem fact55 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic10 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact56 : Finite (WithTopology Bool ⊤) :=
  propLogic11 _ _ _ fact52 fact55 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition57 : Nonempty ℕ := by
  have h96 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h96
  have h95 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h96
    exact (inferInstance))
  exact h95
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition58 : Nonempty (WithTopology Bool ⊤) := by
  have h99 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h99
  have h98 : Nonempty (WithTopology Bool ⊤) := (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h99
    exact (inferInstance))
  exact h98
theorem fact59 : TopologyByExample.CoherentSpace (ℕ × WithTopology Bool ⊤) :=
  have _h97 : Nonempty ℕ := condition57
  have _h100 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic12 _ _ _ _ _ fact25 fact56 («conditional_rule.product-coherent-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact60 : ¬(CompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h103 : Nonempty ℕ := condition57
  have _h104 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic13 _ _ _ fact27 («conditional_rule.product-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact61 : Countable (ℕ × WithTopology Bool ⊤) := inferInstance
theorem fact62 : TopologyByExample.HereditarilySeparableSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact63 : TopologyByExample.CountablyTightSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact64 : ¬(CountablyCompactSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h111 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic14 _ _ fact30 («conditional_rule.product-countably-compact-first-factor» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact65 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact66 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact65 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact67 : FirstCountableTopology (ℕ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact35 fact66 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact68 : FrechetUrysohnSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact69 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic16 _ _ fact55 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact70 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic16 _ _ fact69 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact71 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact70 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact72 : ¬(TopologyByExample.KCSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h127 : Nonempty ℕ := condition57
  have _h128 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic17 _ _ _ fact71 («conditional_rule.product-kc-space-factors» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact73 : ¬(TopologyByExample.KCSquare (ℕ × WithTopology Bool ⊤)) :=
  propLogic16 _ _ fact72 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact74 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact75 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic3 _ _ fact74 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact76 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact77 : LocallyCompactSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic15 _ _ _ fact36 fact76 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact78 : TopologyByExample.ScottTopologySpace (ℕ × WithTopology Bool ⊤) :=
  have _h141 : Nonempty ℕ := condition57
  have _h142 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic18 _ _ _ _ _ fact37 fact56 («conditional_rule.product-scott-transfers» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact79 : SequentialSpace (ℕ × WithTopology Bool ⊤) :=
  propLogic9 _ _ _ fact61 fact78 (fun _ _ ↦ «conditional_rule.countable-scott-implies-sequential» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact80 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact81 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic19 _ _ _ fact53 fact54 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact80 fact81 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact83 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ × WithTopology Bool ⊤)) :=
  have _h154 : Nonempty ℕ := condition57
  have _h155 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic21 _ _ _ fact82 («conditional_rule.product-totally-path-disconnected» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact84 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact85 : ¬(T1Space (ℕ × WithTopology Bool ⊤)) :=
  have _h159 : Nonempty ℕ := condition57
  have _h160 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic21 _ _ _ fact69 («conditional_rule.product-t1» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact86 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact87 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact88 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic6 _ _ _ fact87 fact54 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact89 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic20 _ _ _ fact86 fact88 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact90 : ¬(T2Space (ℕ × WithTopology Bool ⊤)) :=
  have _h169 : Nonempty ℕ := condition57
  have _h170 : Nonempty (WithTopology Bool ⊤) := condition58
  propLogic21 _ _ _ fact89 («conditional_rule.product-t2» (X := (ℕ)) (Y := (WithTopology Bool ⊤)))
theorem fact91 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (ℕ × WithTopology Bool ⊤)) :=
  propLogic16 _ _ fact85 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (ℕ × WithTopology Bool ⊤)))
theorem fact92 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact93 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact94 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact93 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact95 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_finiteRank
theorem fact96 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact95 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OmegaOne)))
theorem fact97 : FirstCountableTopology TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instFirstCountableTopology
theorem fact98 : FrechetUrysohnSpace TopologyByExample.OmegaOne :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OmegaOne)))
theorem fact99 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact100 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h183 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h182 : T2Space TopologyByExample.OmegaOne := propLogic2 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact99 h183
    exact h182
theorem fact101 : T1Space TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact102 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.OmegaOne) :=
  propLogic20 _ _ _ fact98 fact96 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.OmegaOne)))
theorem fact103 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic22 _ _ _ fact101 fact102 (fun _ h2 ↦ «conditional_rule.not-has-nontrivial-convergent-sequence-t1-implies-sequentially-discrete» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact104 : TopologyByExample.KCSpace TopologyByExample.OmegaOne :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne)))
theorem fact105 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact106 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact100 fact105 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact107 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic5 _ _ _ fact106 fact105 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact108 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact109 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact108 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact110 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic23 _ _ fact109 fact109 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact111 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact112 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition113 : Nonempty ℝ := by
  have h202 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h202
theorem fact114 : ¬(Subsingleton ℝ) :=
  have _h203 : Nonempty ℝ := condition113
  propLogic16 _ _ fact112 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact115 : ¬(Countable ℝ) :=
  propLogic24 _ _ _ fact111 fact114 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact116 : ¬(Countable (ℝ × ℝ)) :=
  have _h206 : Nonempty ℝ := condition113
  have _h207 : Nonempty ℝ := condition113
  propLogic25 _ _ fact115 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact117 : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  propLogic26 _ _ _ fact110 fact116 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (ℝ × ℝ)))
theorem fact118 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact119 : T2Space ℝ :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact120 : T2Space (ℝ × ℝ) :=
  propLogic23 _ _ fact119 fact119 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact121 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact122 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact123 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact124 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h219 : Nonempty ℝ := condition113
  have _h220 : Nonempty ℝ := condition113
  propLogic25 _ _ fact123 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact125 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact126 : SecondCountableTopology ℝ :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact127 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact128 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic27 _ _ _ fact127 fact126 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact129 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic3 _ _ fact128 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact130 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact131 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic7 _ _ _ fact130 fact123 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact132 : ¬(CountablyCompactSpace ℝ) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact133 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h235 : Nonempty ℝ := condition113
  propLogic14 _ _ fact132 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact134 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact135 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact136 : LocallyCompactSpace ℝ :=
  propLogic9 _ _ _ fact135 fact125 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact137 : TopologyByExample.CWComplexSpace (ℝ × ℝ) :=
  propLogic28 _ _ _ fact118 fact118 fact136 («conditional_rule.product-cw-complex-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact138 : FirstCountableTopology ℝ :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact139 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic23 _ _ fact138 fact138 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact140 : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact139 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem fact141 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic3 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ × ℝ)))
theorem fact142 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic23 _ _ fact136 fact136 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact143 : SequentialSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact137 (fun _ ↦ «conditional_rule.cw-complex-implies-sequential» (X := (ℝ × ℝ)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic29 _ _ _ fact134 fact114 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h259 : Nonempty ℝ := condition113
  have _h260 : Nonempty ℝ := condition113
  propLogic25 _ _ fact144 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact146 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem fact147 : T1Space ℝ :=
  propLogic3 _ _ fact119 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact148 : T1Space (ℝ × ℝ) :=
  propLogic23 _ _ fact147 fact147 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact149 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact121 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ × ℝ)))
theorem fact150 : ¬(TopologyByExample.CoherentSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_coherentSpace
theorem fact151 : CompactSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.compactSpace
theorem fact152 : TopologyByExample.CountablyTightSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.countablyTightSpace
theorem fact153 : CountablyCompactSpace TopologyByExample.RankExtension :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RankExtension)))
theorem fact154 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.RankExtension := TopologyByExample.RankExtension.uniqueSequentialLimitsSpace
theorem fact155 : ¬(TopologyByExample.KCSpace TopologyByExample.RankExtension) :=
  propLogic16 _ _ fact150 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.RankExtension)))
theorem fact156 : ¬(T2Space TopologyByExample.RankExtension) :=
  propLogic16 _ _ fact155 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact157 : ¬(FirstCountableTopology TopologyByExample.RankExtension) :=
  propLogic26 _ _ _ fact154 fact156 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.RankExtension)))
theorem fact158 : ¬(SequentialSpace TopologyByExample.RankExtension) :=
  propLogic30 _ _ _ fact154 fact155 (fun _ _ ↦ «conditional_rule.sequential-unique-sequential-limits-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact159 : ¬(FrechetUrysohnSpace TopologyByExample.RankExtension) :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.RankExtension)))
theorem fact160 : ¬(TopologyByExample.KCSquare TopologyByExample.RankExtension) :=
  propLogic16 _ _ fact155 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.RankExtension)))
theorem fact161 : ¬(LocallyCompactSpace TopologyByExample.RankExtension) := TopologyByExample.RankExtension.not_locallyCompactSpace
theorem fact162 : T1Space TopologyByExample.RankExtension :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (TopologyByExample.RankExtension)))
theorem fact163 : CompactSpace (Ultrafilter ℕ) := inferInstance
theorem fact164 : SigmaCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Ultrafilter ℕ)))
theorem fact165 : ¬(Cardinal.mk (Ultrafilter ℕ) < Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_less
theorem fact166 : ¬(Countable (Ultrafilter ℕ)) :=
  propLogic16 _ _ fact165 (fun _ ↦ «conditional_rule.countable-implies-cardinality-less-than-c» (X := (Ultrafilter ℕ)))
theorem fact167 : ¬(TopologyByExample.AnticompactSpace (Ultrafilter ℕ)) :=
  propLogic26 _ _ _ fact164 fact166 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact168 : ¬(Cardinal.mk (Ultrafilter ℕ) = Cardinal.continuum) := TopologyByExample.UltrafilterCardinalities.stoneCech_not_continuum
theorem fact169 : ¬(Cardinal.mk (Ultrafilter ℕ) ≤ Cardinal.continuum) :=
  propLogic31 _ _ _ fact165 fact168 (fun h1 h2 ↦ «conditional_rule.cardinality-at-most-c-not-less-implies-cardinality-c» (X := (Ultrafilter ℕ)) (h1 := h1) (h2 := h2))
theorem fact170 : T2Space (Ultrafilter ℕ) := inferInstance
theorem fact171 : TopologyByExample.KCSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (Ultrafilter ℕ)))
theorem fact172 : TopologyByExample.CoherentSpace (Ultrafilter ℕ) :=
  propLogic3 _ _ fact171 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (Ultrafilter ℕ)))
theorem fact173 : ExtremallyDisconnected (Ultrafilter ℕ) := TopologyByExample.StoneCechNaturals.extremallyDisconnected
theorem fact174 : TopologyByExample.FSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact173 (fun _ ↦ «conditional_rule.extremally-disconnected-implies-f-space» (X := (Ultrafilter ℕ)))
theorem fact175 : ¬(Finite (Ultrafilter ℕ)) :=
  propLogic16 _ _ fact166 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Ultrafilter ℕ)))
theorem fact176 : TopologyByExample.ContainsBetaNat (Ultrafilter ℕ) :=
  propLogic32 _ _ _ _ _ fact174 fact163 fact170 fact175 (fun _ _ _ h4 ↦ «conditional_rule.f-space-compact-t2-infinite-implies-contains-beta-nat» (X := (Ultrafilter ℕ)) (h4 := h4))
theorem fact177 : ¬(TopologyByExample.CountablyTightSpace (Ultrafilter ℕ)) :=
  propLogic33 _ _ fact176 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (Ultrafilter ℕ)))
theorem fact178 : CountablyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Ultrafilter ℕ)))
theorem fact179 : ¬(TopologyByExample.ScatteredSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_scatteredSpace
theorem fact180 : ¬(DiscreteTopology (Ultrafilter ℕ)) :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Ultrafilter ℕ)))
theorem fact181 : T1Space (Ultrafilter ℕ) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Ultrafilter ℕ)))
theorem fact182 : ¬(FirstCountableTopology (Ultrafilter ℕ)) :=
  propLogic34 _ _ _ _ fact163 fact181 fact169 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (Ultrafilter ℕ)))
theorem fact183 : TopologyByExample.SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
  propLogic35 _ _ _ fact173 fact170 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (Ultrafilter ℕ)))
theorem fact184 : ¬(FrechetUrysohnSpace (Ultrafilter ℕ)) :=
  propLogic7 _ _ _ fact183 fact180 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (Ultrafilter ℕ)))
theorem fact185 : TopologyByExample.KCSquare (Ultrafilter ℕ) :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (Ultrafilter ℕ)))
theorem fact186 : WeaklyLocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact163 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact187 : RegularSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ _ fact170 fact186 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (Ultrafilter ℕ)))
theorem fact188 : LocallyCompactSpace (Ultrafilter ℕ) :=
  propLogic5 _ _ _ fact187 fact186 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Ultrafilter ℕ)))
theorem fact189 : ¬(SeqCompactSpace (Ultrafilter ℕ)) := TopologyByExample.StoneCechNaturals.not_seqCompactSpace
theorem fact190 : ¬(SequentialSpace (Ultrafilter ℕ)) :=
  propLogic24 _ _ _ fact178 fact189 (fun _ _ ↦ «conditional_rule.sequential-countably-compact-implies-sequentially-compact» (X := (Ultrafilter ℕ)))
theorem fact191 : TopologyByExample.UniqueSequentialLimitsSpace (Ultrafilter ℕ) :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (Ultrafilter ℕ)))
theorem fact192 : CompactSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.compactSpace
theorem fact193 : SigmaCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact194 : ¬(TopologyByExample.HereditarilySeparableSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_hereditarilySeparableSpace
theorem fact195 : ¬(Countable TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-separable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact196 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic26 _ _ _ fact193 fact195 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact197 : ¬(TopologyByExample.AnticompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic36 _ _ _ fact196 («conditional_rule.sum-anticompact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact198 : ∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder := TopologyByExample.LongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact199 : T2Space TopologyByExample.LongRay := by
  first
  | infer_instance
  |
    have h341 : (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) → (T2Space TopologyByExample.LongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.LongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LongRay)
    have h340 : T2Space TopologyByExample.LongRay := propLogic2 (∃ o : LinearOrder TopologyByExample.LongRay, @OrderTopology TopologyByExample.LongRay _ o.toPreorder) (T2Space TopologyByExample.LongRay) fact198 h341
    exact h340
theorem fact200 : TopologyByExample.KCSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LongRay)))
theorem fact201 : TopologyByExample.CoherentSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact200 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.LongRay)))
theorem fact202 : T2Space TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.t2Space
theorem fact203 : TopologyByExample.KCSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact204 : TopologyByExample.CoherentSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact203 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact205 : TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact201 fact204 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact206 : ¬(CompactSpace TopologyByExample.LongRay) := TopologyByExample.LongRay.not_compactSpace
theorem fact207 : ¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic38 _ _ _ fact206 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact208 : FirstCountableTopology TopologyByExample.LongRay := TopologyByExample.LongRay.instFirstCountableTopology
theorem fact209 : FrechetUrysohnSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LongRay)))
theorem fact210 : SequentialSpace TopologyByExample.LongRay :=
  propLogic2 _ _ fact209 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.LongRay)))
theorem fact211 : TopologyByExample.CountablyTightSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.LongRay)))
theorem fact212 : SequentialSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.sequentialSpace
theorem fact213 : TopologyByExample.CountablyTightSpace TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact212 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact214 : TopologyByExample.CountablyTightSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact211 fact213 («conditional_rule.sum-countable-tightness» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact215 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
theorem fact216 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic3 _ _ fact215 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
theorem fact217 : CountablyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact218 : CountablyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact216 fact217 («conditional_rule.sum-countably-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact219 : ¬(FrechetUrysohnSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_frechetUrysohnSpace
theorem fact220 : ¬(FirstCountableTopology TopologyByExample.FranklinCompact.Space) :=
  propLogic0 _ _ fact219 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact221 : ¬(FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic36 _ _ _ fact220 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact222 : ¬(FrechetUrysohnSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic36 _ _ _ fact219 («conditional_rule.sum-frechet-urysohn» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact223 : WeaklyLocallyCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instWeaklyLocallyCompactSpace
theorem fact224 : RegularSpace TopologyByExample.LongRay :=
  propLogic5 _ _ _ fact199 fact223 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.LongRay)))
theorem fact225 : LocallyCompactSpace TopologyByExample.LongRay :=
  propLogic5 _ _ _ fact224 fact223 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.LongRay)))
theorem fact226 : WeaklyLocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact227 : RegularSpace TopologyByExample.FranklinCompact.Space :=
  propLogic5 _ _ _ fact202 fact226 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact228 : LocallyCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic5 _ _ _ fact227 fact226 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact229 : LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact225 fact228 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact230 : SequentialSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact210 fact212 («conditional_rule.sum-sequential» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact231 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinCompact.Space := TopologyByExample.FranklinCompact.scatteredSpace
theorem fact232 : SeqCompactSpace TopologyByExample.FranklinCompact.Space :=
  propLogic9 _ _ _ fact192 fact231 (fun _ _ ↦ «conditional_rule.compact-scattered-implies-sequentially-compact» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact233 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FranklinCompact.Space) := TopologyByExample.FranklinCompact.not_dyadicSpace
theorem fact234 : ¬(Finite TopologyByExample.FranklinCompact.Space) :=
  propLogic30 _ _ _ fact202 fact233 (fun _ _ ↦ «conditional_rule.finite-t2-implies-dyadic» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact235 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.FranklinCompact.Space) :=
  propLogic20 _ _ _ fact232 fact234 (fun _ _ ↦ «conditional_rule.sequentially-discrete-sequentially-compact-implies-finite» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact236 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space))) :=
  propLogic36 _ _ _ fact235 («conditional_rule.sum-sequentially-discrete» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact237 : T1Space TopologyByExample.LongRay :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LongRay)))
theorem fact238 : T1Space TopologyByExample.FranklinCompact.Space :=
  propLogic3 _ _ fact202 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinCompact.Space)))
theorem fact239 : T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.FranklinCompact.Space)) :=
  propLogic37 _ _ _ fact237 fact238 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.FranklinCompact.Space)))
theorem fact240 : ¬(TopologyByExample.CoherentSpace TopologyByExample.Telophase) := TopologyByExample.DomainTheorySeedValues.telophase_not_coherentSpace
theorem fact241 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact242 : ¬(TopologyByExample.ArcConnectedSpace TopologyByExample.Telophase) := TopologyByExample.Telophase.not_arcConnectedSpace
theorem fact243 : CompactSpace TopologyByExample.Telophase := TopologyByExample.Telophase.compactSpace
theorem fact244 : SecondCountableTopology TopologyByExample.Telophase := TopologyByExample.Telophase.secondCountableTopology
theorem fact245 : TopologyByExample.HereditarilySeparableSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (TopologyByExample.Telophase)))
theorem fact246 : TopologyByExample.CountablyTightSpace TopologyByExample.Telophase :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (TopologyByExample.Telophase)))
theorem fact247 : CountablyCompactSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact243 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.Telophase)))
theorem fact248 : FirstCountableTopology TopologyByExample.Telophase :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.Telophase)))
theorem fact249 : FrechetUrysohnSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Telophase)))
theorem fact250 : ¬(TopologyByExample.KCSpace TopologyByExample.Telophase) :=
  propLogic16 _ _ fact240 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.Telophase)))
theorem fact251 : ¬(TopologyByExample.KCSquare TopologyByExample.Telophase) :=
  propLogic16 _ _ fact250 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.Telophase)))
theorem fact252 : LocallyCompactSpace TopologyByExample.Telophase := TopologyByExample.DomainTheorySeedValues.telophase_locallyCompactSpace
theorem fact253 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Telophase := TopologyByExample.Telophase.pathPreconnectedSpace
theorem fact254 : SequentialSpace TopologyByExample.Telophase :=
  propLogic2 _ _ fact249 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.Telophase)))
theorem fact255 : ¬(Subsingleton TopologyByExample.Telophase) :=
  propLogic16 _ _ fact242 (fun _ ↦ «conditional_rule.subsingleton-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact256 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.Telophase) :=
  propLogic29 _ _ _ fact253 fact255 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.Telophase)))
theorem fact257 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Telophase) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (TopologyByExample.Telophase)))
theorem fact258 : T1Space TopologyByExample.Telophase := TopologyByExample.Telophase.t1Space
theorem fact259 : ¬(T2Space TopologyByExample.Telophase) :=
  propLogic20 _ _ _ fact253 fact242 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (TopologyByExample.Telophase)))
theorem fact260 : ¬(TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.Telophase) :=
  propLogic10 _ _ _ fact248 fact259 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (TopologyByExample.Telophase)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared00
