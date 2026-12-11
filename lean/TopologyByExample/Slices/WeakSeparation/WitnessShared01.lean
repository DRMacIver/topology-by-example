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
public import TopologyByExample.Spaces.ArensSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.BiconnectedBridgeParacompactProfiles
public import TopologyByExample.Spaces.BiconnectedBridgeProfiles
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DeletedOrdinalProperties
public import TopologyByExample.Spaces.DeletedOrdinalSquare
public import TopologyByExample.Spaces.DeletedTychonoffPlank
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HalfDisc
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Spaces.LeftRay
public import TopologyByExample.Spaces.LexicographicIntegerOmegaOne
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MisraPart03
public import TopologyByExample.Spaces.MisraPart04
public import TopologyByExample.Spaces.MisraPart05
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.OmegaOnePower
public import TopologyByExample.Spaces.OmegaOneTimesSuccessor
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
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
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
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
namespace TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
open TopologyByExample.Slices.WeakSeparation.Witnesses.Core
theorem fact0 : ZeroDimensionalSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instZeroDimensionalSpace
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.scatteredSpace
theorem fact2 : T0Space TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ArensSpace)))
theorem fact3 : TotallySeparatedSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ _ fact0 fact2 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.ArensSpace)))
theorem fact4 : T2Space TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.ArensSpace)))
theorem fact5 : T1Space TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ArensSpace)))
theorem fact6 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_sequentiallyDiscreteSpace
theorem fact7 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.ArensSpace) :=
  propLogic2 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.ArensSpace)))
theorem fact8 : TopologyByExample.KCSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.ArensSpace)))
theorem fact9 : TopologyByExample.CoherentSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.ArensSpace)))
theorem fact10 : Countable TopologyByExample.ArensSpace := inferInstance
theorem fact11 : SequentialSpace TopologyByExample.ArensSpace := TopologyByExample.ArensSpace.instSequentialSpace
theorem fact12 : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.ArensSpace)))
theorem fact13 : ¬(FrechetUrysohnSpace TopologyByExample.ArensSpace) := TopologyByExample.ArensSpace.not_frechetUrysohnSpace
theorem fact14 : ¬(FirstCountableTopology TopologyByExample.ArensSpace) :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.ArensSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact15 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := by
  have h21 : (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) → (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) → (FirstCountableTopology TopologyByExample.ArensSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.ArensSpace
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology TopologyByExample.ArensSpace)
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology TopologyByExample.ArensSpace)
  have h16 : ¬(∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) := propLogic33 (TopologyByExample.CountablyTightSpace TopologyByExample.ArensSpace) (FirstCountableTopology TopologyByExample.ArensSpace) (∃ o : LinearOrder TopologyByExample.ArensSpace, @OrderTopology TopologyByExample.ArensSpace _ o.toPreorder) fact12 fact14 h21
  exact h16
theorem fact16 : ¬(CompactSpace TopologyByExample.ArensSpace) :=
  propLogic35 _ _ _ _ fact4 fact10 fact15 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.ArensSpace)))
theorem fact17 : CompletelyRegularSpace TopologyByExample.ArensSpace :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.ArensSpace)))
theorem fact18 : RegularSpace TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact17 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.ArensSpace)))
theorem fact19 : HereditarilyLindelofSpace TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.countable-implies-hereditarily-lindelof» (X := (TopologyByExample.ArensSpace)))
theorem fact20 : PerfectlyNormalSpace TopologyByExample.ArensSpace :=
  propLogic6 _ _ _ fact18 fact19 (fun _ _ ↦ «conditional_rule.regular-hereditarily-lindelof-implies-perfectly-normal» (X := (TopologyByExample.ArensSpace)))
theorem fact21 : ¬(CountablyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic2 _ _ _ fact20 fact14 (fun _ _ ↦ «conditional_rule.countably-compact-perfectly-normal-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact22 : ¬(SecondCountableTopology TopologyByExample.ArensSpace) :=
  propLogic3 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact23 : ¬(LocallyCompactSpace TopologyByExample.ArensSpace) :=
  propLogic36 _ _ _ _ fact10 fact4 fact22 (fun _ _ _ ↦ «conditional_rule.countable-locally-compact-t2-implies-second-countable» (X := (TopologyByExample.ArensSpace)))
theorem fact24 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.ArensSpace :=
  propLogic4 _ _ fact8 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.ArensSpace)))
theorem fact25 : ¬(TopologyByExample.CoherentSpace TopologyByExample.DoubleUltrafilter.Space) := TopologyByExample.DoubleUltrafilter.not_coherentSpace
theorem fact26 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact27 : TopologyByExample.ContainsBetaNat TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.containsBetaNat
theorem fact28 : ¬(Cardinal.mk TopologyByExample.DoubleUltrafilter.Space ≤ Cardinal.continuum) :=
  propLogic37 _ _ fact27 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact29 : CompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.compactSpace
theorem fact30 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic20 _ _ fact27 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact31 : CountablyCompactSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact32 : T1Space TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.t1Space
theorem fact33 : ¬(FirstCountableTopology TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic21 _ _ _ _ fact29 fact32 fact28 (fun _ _ _ ↦ «conditional_rule.compact-first-countable-t1-implies-cardinality-at-most-c» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact34 : ¬(SequentialSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact30 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact35 : ¬(FrechetUrysohnSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact36 : ¬(TopologyByExample.KCSpace TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact25 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact37 : ¬(TopologyByExample.KCSquare TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.kc-square-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact38 : LocallyCompactSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.locallyCompactSpace
theorem fact39 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.DoubleUltrafilter.Space := TopologyByExample.DoubleUltrafilter.sequentiallyDiscreteSpace
theorem fact40 : ¬(T2Space TopologyByExample.DoubleUltrafilter.Space) :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact41 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.DoubleUltrafilter.Space :=
  propLogic4 _ _ fact39 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (TopologyByExample.DoubleUltrafilter.Space)))
theorem fact42 : Finite Bool :=
  have h63 : Finite Bool := inferInstance
  let : Finite Bool := h63
  (by
    let X := Bool
    let h_finite := h63
    exact (inferInstance))
theorem fact43 : AlexandrovDiscrete Bool :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact44 : CompactSpace Bool :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact45 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact46 : SecondCountableTopology Bool :=
  propLogic4 _ _ fact45 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact47 : TopologyByExample.HereditarilySeparableSpace Bool :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (Bool)))
theorem fact48 : TopologyByExample.CountablyTightSpace Bool :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (Bool)))
theorem fact49 : CountablyCompactSpace Bool :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Bool)))
theorem fact50 : FirstCountableTopology Bool :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (Bool)))
theorem fact51 : FrechetUrysohnSpace Bool :=
  propLogic4 _ _ fact50 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (Bool)))
theorem fact52 : LocallyCompactSpace Bool :=
  propLogic4 _ _ fact43 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact53 : SequentialSpace Bool :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (Bool)))
theorem fact54 : TopologyByExample.SubmetrizableSpace TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.submetrizableSpace
theorem fact55 : TopologyByExample.FunctionallyHausdorffSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.submetrizable-implies-functionally-hausdorff» (X := (TopologyByExample.HalfDisc)))
theorem fact56 : T25Space TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact55 (fun _ ↦ «conditional_rule.functionally-hausdorff-implies-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact57 : T2Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.urysohn-implies-t2» (X := (TopologyByExample.HalfDisc)))
theorem fact58 : T1Space TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.HalfDisc)))
theorem fact59 : FirstCountableTopology TopologyByExample.HalfDisc := TopologyByExample.HalfDisc.firstCountableTopology
theorem fact60 : FrechetUrysohnSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact59 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.HalfDisc)))
theorem fact61 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_semiregularSpace
theorem fact62 : ¬(RegularSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.HalfDisc)))
theorem fact63 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact64 : ¬(DiscreteTopology TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.HalfDisc)))
theorem fact65 : ¬(TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.HalfDisc) :=
  propLogic7 _ _ _ fact60 fact64 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact66 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.HalfDisc) :=
  propLogic2 _ _ _ fact58 fact65 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.HalfDisc)))
theorem fact67 : TopologyByExample.KCSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.HalfDisc)))
theorem fact68 : TopologyByExample.CoherentSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.HalfDisc)))
theorem fact69 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.HalfDisc) := TopologyByExample.HalfDisc.not_pseudocompactSpace
theorem fact70 : ¬(CountablyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.HalfDisc)))
theorem fact71 : ¬(CompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact72 : SequentialSpace TopologyByExample.HalfDisc :=
  propLogic4 _ _ fact60 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.HalfDisc)))
theorem fact73 : TopologyByExample.CountablyTightSpace TopologyByExample.HalfDisc :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.sequential-implies-countable-tightness» (X := (TopologyByExample.HalfDisc)))
theorem fact74 : ¬(WeaklyLocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic38 _ _ _ fact57 fact62 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.HalfDisc)))
theorem fact75 : ¬(LocallyCompactSpace TopologyByExample.HalfDisc) :=
  propLogic1 _ _ fact74 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.HalfDisc)))
theorem fact76 : Countable (WithTopology Bool ⊤) := inferInstance
theorem fact77 : ¬(Subsingleton (WithTopology Bool ⊤)) :=
  have h121 : Nontrivial (WithTopology Bool ⊤) := inferInstance
  let : Nontrivial (WithTopology Bool ⊤) := h121
  (by
    let X := WithTopology Bool ⊤
    let h_nontrivial := h121
    exact (not_subsingleton X))
theorem fact78 : ¬(TopologyByExample.ArcConnectedSpace (WithTopology Bool ⊤)) :=
  propLogic8 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact79 : TopologyByExample.HasDispersionPoint (WithTopology Bool ⊤) := TopologyByExample.DispersionExamples.indiscrete_pair_dispersion
theorem fact80 : TopologyByExample.BiconnectedSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.dispersion-point-implies-biconnected» (X := (WithTopology Bool ⊤)))
theorem fact81 : IndiscreteTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact82 : TopologicalSpace.NoetherianSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (WithTopology Bool ⊤)))
theorem fact83 : PrespectralSpace (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.noetherian-implies-compact-open-basis» (X := (WithTopology Bool ⊤)))
theorem fact84 : ¬(DiscreteTopology (WithTopology Bool ⊤)) :=
  propLogic39 _ _ _ fact81 fact77 (fun _ _ ↦ «conditional_rule.discrete-indiscrete-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact85 : ¬(T0Space (WithTopology Bool ⊤)) :=
  propLogic28 _ _ _ fact81 fact77 (fun _ _ ↦ «conditional_rule.indiscrete-t0-implies-subsingleton» (X := (WithTopology Bool ⊤)))
theorem fact86 : Finite (WithTopology Bool ⊤) :=
  propLogic40 _ _ _ fact80 fact85 (fun _ h2 ↦ «conditional_rule.biconnected-not-t0-implies-finite» (X := (WithTopology Bool ⊤)) (h2 := h2))
theorem fact87 : SecondCountableTopology (WithTopology Bool ⊤) :=
  (by
    let X := WithTopology Bool ⊤
    exact (inferInstance))
theorem fact88 : FirstCountableTopology (WithTopology Bool ⊤) :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (WithTopology Bool ⊤)))
theorem fact89 : ¬(T1Space (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (WithTopology Bool ⊤)))
theorem fact90 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (WithTopology Bool ⊤)) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.unique-sequential-limits-implies-t1» (X := (WithTopology Bool ⊤)))
theorem fact91 : ¬(TopologyByExample.KCSpace (WithTopology Bool ⊤)) :=
  propLogic1 _ _ fact90 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (WithTopology Bool ⊤)))
theorem fact92 : LocallyCompactSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact83 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (WithTopology Bool ⊤)))
theorem fact93 : LocallyPathConnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact94 : TopologyByExample.PathPreconnectedSpace (WithTopology Bool ⊤) :=
  propLogic4 _ _ fact81 (fun _ ↦ «conditional_rule.indiscrete-implies-path-connected» (X := (WithTopology Bool ⊤)))
theorem fact95 : ¬(T2Space (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact94 fact78 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (WithTopology Bool ⊤)))
theorem fact96 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (WithTopology Bool ⊤)) :=
  propLogic7 _ _ _ fact93 fact84 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (WithTopology Bool ⊤)))
theorem fact97 : TopologyByExample.AnticompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instAnticompactSpace
theorem fact98 : TopologyByExample.CoherentSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic4 _ _ fact97 (fun _ ↦ «conditional_rule.anticompact-implies-coherent» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact99 : ¬(WeaklyLocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) := TopologyByExample.LexicographicIntegerOmegaOne.not_weaklyLocallyCompact
theorem fact100 : ¬(CompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact101 : ∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder := TopologyByExample.LexicographicIntegerOmegaOne.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact102 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h161 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := h1) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-radial» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne)
    have h160 : TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (TopologyByExample.RadialSpace TopologyByExample.LexicographicIntegerOmegaOne) fact101 h161
    exact h160
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact103 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := by
  first
  | infer_instance
  |
    have h166 : (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) → (T2Space TopologyByExample.LexicographicIntegerOmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.LexicographicIntegerOmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.LexicographicIntegerOmegaOne)
    have h165 : T2Space TopologyByExample.LexicographicIntegerOmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.LexicographicIntegerOmegaOne, @OrderTopology TopologyByExample.LexicographicIntegerOmegaOne _ o.toPreorder) (T2Space TopologyByExample.LexicographicIntegerOmegaOne) fact101 h166
    exact h165
theorem fact104 : T1Space TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact105 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic22 _ _ _ fact97 fact104 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact106 : ¬(DiscreteTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact107 : ¬(FrechetUrysohnSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic9 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact108 : ¬(TopologyByExample.CountablyTightSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic41 _ _ _ fact102 fact107 (fun _ _ ↦ «conditional_rule.radial-countable-tightness-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact109 : ParacompactSpace TopologyByExample.LexicographicIntegerOmegaOne := TopologyByExample.LexicographicIntegerOmegaOne.instParacompactSpace
theorem fact110 : ¬(CountablyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic9 _ _ _ fact109 fact100 (fun _ _ ↦ «conditional_rule.paracompact-countably-compact-implies-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact111 : ¬(FirstCountableTopology TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic1 _ _ fact107 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact112 : TopologyByExample.KCSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact113 : TopologyByExample.KCSquare TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact114 : ¬(LocallyCompactSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact115 : ¬(SequentialSpace TopologyByExample.LexicographicIntegerOmegaOne) :=
  propLogic42 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.sequential-sequentially-discrete-implies-discrete» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact116 : TopologyByExample.UniqueSequentialLimitsSpace TopologyByExample.LexicographicIntegerOmegaOne :=
  propLogic4 _ _ fact112 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.LexicographicIntegerOmegaOne)))
theorem fact117 : CompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact118 : ∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder := TopologyByExample.OmegaOnePlusOne.linearlyOrderable
theorem fact119 : ∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder := TopologyByExample.OmegaOne.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact120 : T2Space TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h193 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (T2Space TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OmegaOne)
    have h192 : T2Space TopologyByExample.OmegaOne := propLogic4 (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (T2Space TopologyByExample.OmegaOne) fact119 h193
    exact h192
theorem fact121 : T1Space TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact120 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact122 : ∀ s : Set TopologyByExample.OmegaOne, s.Countable → IsCompact (closure s) := TopologyByExample.OmegaOne.omegaBounded
theorem fact123 : CountablyCompactSpace TopologyByExample.OmegaOne :=
  propLogic0 _ _ fact122 (fun h1 ↦ «conditional_rule.omega-bounded-implies-countably-compact» (X := (TopologyByExample.OmegaOne)) (h1 := h1))
theorem fact124 : ¬(CompactSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_compactSpace
theorem fact125 : ¬(LindelofSpace TopologyByExample.OmegaOne) :=
  propLogic7 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact126 : ¬(FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) :=
  propLogic43 _ _ _ fact121 fact125 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact127 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := by
  have h200 : (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) → (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) → (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) := by
    clear * -
    let X : Type _ := OnePoint TopologyByExample.OmegaOne
    intro h1 h2
    let : TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne) := h2
    first
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := h1) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
    | exact («conditional_rule.linearly-orderable-countable-tightness-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : FirstCountableTopology (OnePoint TopologyByExample.OmegaOne))
  have h189 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) := propLogic41 (TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OmegaOne)) (FirstCountableTopology (OnePoint TopologyByExample.OmegaOne)) (∃ o : LinearOrder (OnePoint TopologyByExample.OmegaOne), @OrderTopology (OnePoint TopologyByExample.OmegaOne) _ o.toPreorder) fact118 fact126 h200
  exact h189
theorem fact128 : WeaklyLocallyCompactSpace TopologyByExample.OmegaOne := TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace
theorem fact129 : RegularSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic44 _ _ _ _ fact120 fact128 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OmegaOne)))
theorem fact130 : WeaklyLocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact117 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact131 : LocallyCompactSpace (OnePoint TopologyByExample.OmegaOne) :=
  propLogic12 _ _ _ fact129 fact130 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (OnePoint TopologyByExample.OmegaOne)))
theorem fact132 : ¬(SequentialSpace (OnePoint TopologyByExample.OmegaOne)) := TopologyByExample.OmegaOnePlusOne.not_sequentialSpace
theorem fact133 : T1Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic45 _ _ fact121 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OmegaOne)))
theorem fact134 : T2Space (OnePoint TopologyByExample.OmegaOne) :=
  propLogic46 _ _ _ fact120 fact128 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OmegaOne)))
theorem fact135 : T1Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact121 fact133 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact136 : WeaklyLocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact128 fact130 (fun _ _ ↦ «conditional_rule.product-weakly-locally-compact.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact137 : ¬(PerfectlyNormalSpace TopologyByExample.OmegaOne) := TopologyByExample.OmegaOne.not_perfectlyNormalSpace
theorem fact138 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.OmegaOne)))
theorem fact139 : ¬(DiscreteTopology TopologyByExample.OmegaOne) :=
  propLogic1 _ _ fact138 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition140 : Nonempty (OnePoint TopologyByExample.OmegaOne) := by
  have h221 : Nonempty (OnePoint TopologyByExample.OmegaOne) := inferInstance
  exact h221
theorem fact141 : ¬(DiscreteTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h222 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition140
  propLogic47 _ _ fact139 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact142 : ¬(TopologyByExample.AnticompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogic34 _ _ _ _ fact135 fact136 fact141 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem fact143 : T2Space (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact120 fact134 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact144 : TopologyByExample.KCSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem fact145 : TopologyByExample.CoherentSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition146 : Nonempty TopologyByExample.OmegaOne := by
  have h232 : Nonempty TopologyByExample.OmegaOne := inferInstance
  exact h232
theorem fact147 : ¬(CompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h233 : Nonempty TopologyByExample.OmegaOne := condition146
  have _h234 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition140
  propLogic48 _ _ _ fact124 («conditional_rule.product-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact148 : ¬(TopologyByExample.CountablyTightSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h237 : Nonempty TopologyByExample.OmegaOne := condition146
  have _h238 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition140
  propLogic49 _ _ _ fact127 («conditional_rule.product-countable-tightness-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact149 : CountablyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic50 _ _ _ _ _ fact123 fact117 («conditional_rule.product-countably-compact-compact-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact150 : ¬(FirstCountableTopology (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h243 : Nonempty TopologyByExample.OmegaOne := condition146
  propLogic47 _ _ fact126 («conditional_rule.product-first-countable-second-factor» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact151 : ¬(SequentialSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  have _h247 : Nonempty TopologyByExample.OmegaOne := condition146
  have _h248 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition140
  propLogic49 _ _ _ fact132 («conditional_rule.product-sequential-factors» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact152 : ¬(FrechetUrysohnSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact153 : SeqCompactSpace TopologyByExample.OmegaOne := by
  first
  | infer_instance
  |
    have h254 : (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) → (CountablyCompactSpace TopologyByExample.OmegaOne) → (SeqCompactSpace TopologyByExample.OmegaOne) := by
      clear * -
      let X : Type _ := TopologyByExample.OmegaOne
      intro h1 h2
      let : CountablyCompactSpace TopologyByExample.OmegaOne := h2
      first
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := h1) : SeqCompactSpace TopologyByExample.OmegaOne)
      | exact («conditional_rule.linearly-orderable-countably-compact-implies-sequentially-compact» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : SeqCompactSpace TopologyByExample.OmegaOne)
    have h253 : SeqCompactSpace TopologyByExample.OmegaOne := propLogic10 (CountablyCompactSpace TopologyByExample.OmegaOne) (∃ o : LinearOrder TopologyByExample.OmegaOne, @OrderTopology TopologyByExample.OmegaOne _ o.toPreorder) (SeqCompactSpace TopologyByExample.OmegaOne) fact119 fact123 h254
    exact h253
theorem fact154 : ¬(Finite TopologyByExample.OmegaOne) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact155 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.OmegaOne :=
  propLogic11 _ _ _ fact153 fact154 (fun _ h2 ↦ «conditional_rule.sequentially-compact-infinite-implies-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (h2 := h2))
theorem fact156 : TopologyByExample.HasNontrivialConvergentSequence (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  have _h258 : Nonempty TopologyByExample.OmegaOne := condition146
  have _h259 : Nonempty (OnePoint TopologyByExample.OmegaOne) := condition140
  propLogic51 _ _ _ fact155 («conditional_rule.product-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact157 : RegularSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact120 fact128 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OmegaOne)))
theorem fact158 : LocallyCompactSpace TopologyByExample.OmegaOne :=
  propLogic12 _ _ _ fact157 fact128 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.OmegaOne)))
theorem fact159 : LocallyCompactSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic10 _ _ _ fact158 fact131 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.OmegaOne)) (Y := (OnePoint TopologyByExample.OmegaOne)))
theorem fact160 : ¬(TopologyByExample.SequentiallyDiscreteSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)) :=
  propLogic15 _ _ fact156 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem fact161 : TopologyByExample.UniqueSequentialLimitsSpace (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne) :=
  propLogic4 _ _ fact144 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (TopologyByExample.OmegaOne × OnePoint TopologyByExample.OmegaOne)))
theorem fact162 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact163 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact162 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact164 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic52 _ _ fact163 fact163 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact165 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact166 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition167 : Nonempty ℝ := by
  have h279 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h279
theorem fact168 : ¬(Subsingleton ℝ) :=
  have _h280 : Nonempty ℝ := condition167
  propLogic3 _ _ fact166 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact169 : ¬(Countable ℝ) :=
  propLogic23 _ _ _ fact165 fact168 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact170 : ¬(Countable (ℝ × ℝ)) :=
  have _h283 : Nonempty ℝ := condition167
  have _h284 : Nonempty ℝ := condition167
  propLogic53 _ _ fact169 («conditional_rule.product-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact171 : ¬(TopologyByExample.AnticompactSpace (ℝ × ℝ)) :=
  propLogic2 _ _ _ fact164 fact170 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (ℝ × ℝ)))
theorem fact172 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact173 : T2Space ℝ :=
  propLogic4 _ _ fact172 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact174 : T2Space (ℝ × ℝ) :=
  propLogic52 _ _ fact173 fact173 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact175 : TopologyByExample.KCSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℝ × ℝ)))
theorem fact176 : TopologyByExample.CoherentSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact175 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (ℝ × ℝ)))
theorem fact177 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact178 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h296 : Nonempty ℝ := condition167
  have _h297 : Nonempty ℝ := condition167
  propLogic53 _ _ fact177 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact179 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact180 : SecondCountableTopology ℝ :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact181 : TopologyByExample.HereditarilySeparableSpace ℝ :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-hereditarily-separable» (X := (ℝ)))
theorem fact182 : TopologyByExample.HereditarilySeparableSpace (ℝ × ℝ) :=
  propLogic54 _ _ _ fact181 fact180 («conditional_rule.product-hereditarily-separable-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact183 : TopologyByExample.CountablyTightSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.hereditarily-separable-implies-countable-tightness» (X := (ℝ × ℝ)))
theorem fact184 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact185 : ¬(TopologyByExample.PseudocompactSpace ℝ) :=
  propLogic9 _ _ _ fact184 fact177 (fun _ _ ↦ «conditional_rule.realcompact-pseudocompact-implies-compact» (X := (ℝ)))
theorem fact186 : ¬(CountablyCompactSpace ℝ) :=
  propLogic1 _ _ fact185 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (ℝ)))
theorem fact187 : ¬(CountablyCompactSpace (ℝ × ℝ)) :=
  have _h312 : Nonempty ℝ := condition167
  propLogic47 _ _ fact186 («conditional_rule.product-countably-compact-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact188 : FirstCountableTopology ℝ :=
  propLogic0 _ _ fact180 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (ℝ)))
theorem fact189 : FirstCountableTopology (ℝ × ℝ) :=
  propLogic52 _ _ fact188 fact188 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact190 : FrechetUrysohnSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact189 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (ℝ × ℝ)))
theorem fact191 : TopologyByExample.KCSquare (ℝ × ℝ) :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.t2-implies-kc-square» (X := (ℝ × ℝ)))
theorem fact192 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact193 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact194 : LocallyCompactSpace ℝ :=
  propLogic55 _ _ _ fact193 fact179 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact195 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic52 _ _ fact194 fact194 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact196 : SequentialSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact190 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (ℝ × ℝ)))
theorem fact197 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic33 _ _ _ fact192 fact168 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h334 : Nonempty ℝ := condition167
  have _h335 : Nonempty ℝ := condition167
  propLogic53 _ _ fact197 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact199 : ¬(TopologyByExample.SequentiallyDiscreteSpace (ℝ × ℝ)) :=
  propLogic1 _ _ fact198 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℝ × ℝ)))
theorem fact200 : T1Space ℝ :=
  propLogic0 _ _ fact173 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact201 : T1Space (ℝ × ℝ) :=
  propLogic52 _ _ fact200 fact200 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : TopologyByExample.UniqueSequentialLimitsSpace (ℝ × ℝ) :=
  propLogic4 _ _ fact175 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (ℝ × ℝ)))
theorem fact203 : T1Space (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact204 : ¬(TopologyByExample.WellFilteredSpace (CofiniteTopology ℕ)) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_not_wellFilteredSpace
theorem fact205 : ¬(TopologyByExample.KCSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (CofiniteTopology ℕ)))
theorem fact206 : ¬(TopologyByExample.AnticompactSpace (CofiniteTopology ℕ)) :=
  propLogic2 _ _ _ fact203 fact205 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-kc-space» (X := (CofiniteTopology ℕ)))
theorem fact207 : ¬(TopologyByExample.AnticompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact206 («conditional_rule.sum-anticompact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact208 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact209 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h354 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h353 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact208 h354
    exact h353
theorem fact210 : TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic56 _ _ _ _ _ _ _ _ _ _ fact209 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
theorem fact211 : TopologicalSpace.NoetherianSpace (CofiniteTopology ℕ) := TopologyByExample.DomainTheorySeedValues.cofiniteNat_noetherianSpace
theorem fact212 : TopologyByExample.CoherentSpace (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact211 (fun _ ↦ «conditional_rule.noetherian-implies-coherent» (X := (CofiniteTopology ℕ)))
theorem fact213 : TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact210 fact212 («conditional_rule.sum-coherent» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact214 : CompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic14 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
theorem fact215 : CompactSpace (CofiniteTopology ℕ) :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact216 : CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact214 fact215 («conditional_rule.sum-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact217 : ¬(TopologyByExample.CountablyTightSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.CompactHausdorff.longCircle_not_countablyTight
theorem fact218 : ¬(TopologyByExample.CountablyTightSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic26 _ _ _ fact217 («conditional_rule.sum-countable-tightness» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact219 : CountablyCompactSpace (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic4 _ _ fact214 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact220 : CountablyCompactSpace (CofiniteTopology ℕ) :=
  propLogic4 _ _ fact215 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (CofiniteTopology ℕ)))
theorem fact221 : CountablyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact219 fact220 («conditional_rule.sum-countably-compact» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact222 : ¬(SequentialSpace (OnePoint TopologyByExample.OpenLongRay)) := TopologyByExample.LongCircle.not_sequentialSpace
theorem fact223 : ¬(FrechetUrysohnSpace (OnePoint TopologyByExample.OpenLongRay)) :=
  propLogic1 _ _ fact222 (fun _ ↦ «conditional_rule.frechet-urysohn-implies-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)))
theorem fact224 : ¬(FrechetUrysohnSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic26 _ _ _ fact223 («conditional_rule.sum-frechet-urysohn» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact225 : ¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact205 («conditional_rule.sum-kc-space» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact226 : ¬(T2Space (CofiniteTopology ℕ)) :=
  have h381 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h381
  (by
    let X := ℕ
    let h_infinite := h381
    exact (TopologyByExample.CofiniteTopology.not_t2Space))
theorem fact227 : ¬(TopologyByExample.KCSquare (CofiniteTopology ℕ)) :=
  propLogic27 _ _ _ fact215 fact226 (fun _ _ ↦ «conditional_rule.compact-kc-square-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact228 : ¬(TopologyByExample.KCSquare ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact227 («conditional_rule.sum-kc-square» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact229 : ¬(SequentialSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic26 _ _ _ fact222 («conditional_rule.sum-sequential» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact230 : SecondCountableTopology (CofiniteTopology ℕ) :=
  have h391 : Countable ℕ := inferInstance
  let : Countable ℕ := h391
  (by
    let X := ℕ
    let h_countable := h391
    exact (TopologyByExample.CofiniteTopology.secondCountableTopology))
theorem fact231 : FirstCountableTopology (CofiniteTopology ℕ) :=
  propLogic0 _ _ fact230 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (CofiniteTopology ℕ)))
theorem fact232 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (CofiniteTopology ℕ)) :=
  propLogic28 _ _ _ fact231 fact226 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (CofiniteTopology ℕ)))
theorem fact233 : ¬(TopologyByExample.SequentiallyDiscreteSpace (CofiniteTopology ℕ)) :=
  propLogic1 _ _ fact232 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-unique-sequential-limits» (X := (CofiniteTopology ℕ)))
theorem fact234 : ¬(TopologyByExample.SequentiallyDiscreteSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact233 («conditional_rule.sum-sequentially-discrete» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact235 : T1Space TopologyByExample.OpenLongRay :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact236 : T1Space (OnePoint TopologyByExample.OpenLongRay) :=
  propLogic45 _ _ fact235 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
theorem fact237 : T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ)) :=
  propLogic25 _ _ _ fact236 fact203 («conditional_rule.sum-t1» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact238 : ¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact226 («conditional_rule.sum-t2» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
theorem fact239 : ¬(TopologyByExample.UniqueSequentialLimitsSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ (CofiniteTopology ℕ))) :=
  propLogic24 _ _ _ fact232 («conditional_rule.sum-unique-sequential-limits» (X := (OnePoint TopologyByExample.OpenLongRay)) (Y := (CofiniteTopology ℕ)))
end TopologyByExample.Slices.WeakSeparation.Witnesses.Shared01
