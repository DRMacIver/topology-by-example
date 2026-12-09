/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.PolishSpaces.WitnessCore
import TopologyByExample.Axioms.TowerNumber
import TopologyByExample.Operators.ClosedExtension
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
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
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.StationaryGraphTail
import TopologyByExample.Theorems.StationaryGraphTopology
import TopologyByExample.Theorems.StationaryOrdinal
import TopologyByExample.Theorems.StoneCechConstruction
import TopologyByExample.Theorems.StoneCechZeroSetConstruction
import TopologyByExample.Theorems.StoneFiniteCode
import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Theorems.SuslinCarrier
public import TopologyByExample.Theorems.TangentDiscArcs
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 03).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact5 : BaireSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact8 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact10 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact11 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact12 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact13 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact14 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic4 _ _ _ fact2 fact13 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact15 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact16 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic41 _ _ _ _ _ fact11 fact14 fact5 fact15 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact17 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact18 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact19 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact18 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact20 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact21 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ _ _ _ fact17 fact4 fact19 fact20 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact22 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact21 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact22 fact14 fact4 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact24 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact25 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact24 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact27 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic8 _ _ fact25 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact28 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ _ fact11 fact19 fact27 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact29 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic8 _ _ fact24 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact30 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact29 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact31 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h46 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * - 
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h45 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact11 fact24 h46
  exact h45
theorem fact32 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact33 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ _ _ fact18 fact5 fact17 fact12 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact34 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact35 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact11 fact25 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact36 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic18 _ _ _ _ fact1 fact18 fact35 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact37 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact38 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic19 _ _ _ fact19 fact35 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact39 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact40 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic20 _ _ _ fact34 fact27 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact41 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact42 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ _ fact14 fact9 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact43 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact11 fact30 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact44 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact45 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact46 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact47 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact45 fact46 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact48 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact49 : CountablyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact50 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.PolCompactum)))
theorem fact51 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic4 _ _ _ fact49 fact50 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact52 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact53 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic43 _ _ _ _ fact51 fact52 fact48 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact54 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic7 _ _ fact53 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact55 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact56 : T2Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact57 : T1Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact58 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic46 _ _ _ _ _ fact55 fact52 fact57 fact54 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact59 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact60 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolCompactum)))
theorem fact61 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact63 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact64 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact65 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact66 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact62 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact67 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact68 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact69 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact70 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact69 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact71 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact72 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact73 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact74 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact75 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact76 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact77 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact78 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact79 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact80 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h115 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic8 _ _ fact76 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact81 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic15 _ _ _ _ fact70 fact79 fact80 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact82 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact83 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact84 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact85 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact86 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact87 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact88 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact89 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic12 _ _ _ fact86 fact73 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact90 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact91 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact92 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic11 _ _ _ fact84 fact73 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact93 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic23 _ _ _ fact66 fact83 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact94 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic4 _ _ _ fact66 fact93 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact95 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ fact77 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact96 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ fact95 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact97 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic13 _ _ _ _ fact94 fact68 fact71 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact98 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic11 _ _ _ fact83 fact72 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact99 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact100 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact101 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact102 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact103 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact104 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact105 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h145 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * - 
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h144 : CompletelyNormalSpace ℝ := propLogic2 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact104 h145
    exact h144
theorem fact106 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact107 : CompletelyRegularSpace ℝ :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact108 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact109 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact110 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact111 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact112 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic2 _ _ fact110 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact113 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact114 : ¬(Subsingleton ℝ) :=
  have _h156 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic8 _ _ fact113 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact115 : ¬(DiscreteTopology ℝ) :=
  propLogic6 _ _ _ fact109 fact114 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact116 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact112 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact117 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact118 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact119 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic10 _ _ _ fact118 fact115 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact120 : ¬(IndiscreteTopology ℝ) :=
  propLogic8 _ _ fact102 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact121 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact122 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact121 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact123 : LindelofSpace ℝ :=
  propLogic2 _ _ fact122 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact124 : LocallyCompactSpace ℝ :=
  propLogic30 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact125 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact126 : LocallyConnectedSpace ℝ :=
  propLogic2 _ _ fact125 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact127 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact128 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact129 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact130 : RegularSpace ℝ :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact131 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic47 _ _ _ fact110 fact129 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact132 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic9 _ _ _ fact100 fact114 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact133 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic23 _ _ _ fact127 fact123 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact134 : SecondCountableTopology ℝ :=
  propLogic4 _ _ _ fact127 fact133 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact135 : T2Space ℝ := by
  first
  | infer_instance
  |
    have h191 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (T2Space ℝ) := by
      clear * - 
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space ℝ)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space ℝ)
    have h190 : T2Space ℝ := propLogic0 (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) (T2Space ℝ) fact104 h191
    exact h190
theorem fact136 : T1Space ℝ :=
  propLogic2 _ _ fact135 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact137 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic8 _ _ fact129 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact138 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic20 _ _ _ fact108 fact114 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact139 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic8 _ _ fact137 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact140 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic13 _ _ _ _ fact134 fact105 fact111 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact141 : WeaklyLocallyCompactSpace ℝ :=
  propLogic0 _ _ fact121 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (ℝ)) (h1 := h1))
theorem fact142 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic17 _ _ _ fact109 fact120 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact143 : CompactSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.compactSpace
theorem fact144 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.isCompletelyMetrizableSpace
theorem fact145 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact144 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidDendrite)))
theorem fact146 : PerfectlyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact147 : CompletelyNormalSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidDendrite)))
theorem fact148 : TopologyByExample.FixedPointProperty TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.fixedPointProperty
theorem fact149 : PreconnectedSpace TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact150 : T2Space TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.t2Space
theorem fact151 : SecondCountableTopology TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.secondCountableTopology
theorem fact152 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := TopologyByExample.RigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact153 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := by
  have h215 : (SecondCountableTopology TopologyByExample.RigidDendrite) → (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) := by
    clear * - 
    let X : Type _ := TopologyByExample.RigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.RigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite)
  have h214 : ¬(∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) := propLogic10 (TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidDendrite) (∃ o : LinearOrder TopologyByExample.RigidDendrite, @OrderTopology TopologyByExample.RigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.RigidDendrite) fact151 fact152 h215
  exact h214
theorem fact154 : ¬(Countable TopologyByExample.RigidDendrite) :=
  propLogic15 _ _ _ _ fact143 fact150 fact153 (fun _ _ _ ↦ «conditional_rule.mazurkiewicz-sierpinski-countable-compact-t2-linearly-orderable» (X := (TopologyByExample.RigidDendrite)))
theorem fact155 : TopologicalSpace.SeparableSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RigidDendrite)))
theorem fact156 : T1Space TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact150 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RigidDendrite)))
theorem fact157 : TopologyByExample.RigidSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.rigidSpace
theorem fact158 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.RigidDendrite)))
theorem fact159 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact158 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RigidDendrite)))
theorem fact160 : ¬(ZeroDimensionalSpace TopologyByExample.RigidDendrite) :=
  propLogic25 _ _ _ _ fact151 fact156 fact152 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.RigidDendrite)))
theorem fact161 : ¬(DiscreteTopology TopologyByExample.RigidDendrite) :=
  propLogic7 _ _ fact160 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact162 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidDendrite) :=
  propLogic45 _ _ _ _ _ fact155 fact156 fact159 fact161 (fun _ _ _ _ ↦ «conditional_rule.separable-t1-cdh-torsion-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact163 : SigmaCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact164 : RegularSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidDendrite)))
theorem fact165 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.hasCountableDispersionSet
theorem fact166 : TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidDendrite :=
  propLogic3 _ _ _ _ _ fact163 fact164 fact156 fact165 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.RigidDendrite)))
theorem fact167 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact168 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic5 _ _ _ _ fact167 fact151 fact164 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact169 : LocallyConnectedSpace TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.locallyConnectedSpace
theorem fact170 : LocallyPathConnectedSpace TopologyByExample.RigidDendrite :=
  propLogic30 _ _ _ fact144 fact169 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.RigidDendrite)))
theorem fact171 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidDendrite) :=
  propLogic48 _ _ _ _ _ fact163 fact164 fact156 fact160 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-punctiform-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact172 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidDendrite) :=
  propLogic10 _ _ _ fact151 fact154 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RigidDendrite)))
theorem fact173 : WeaklyLocallyCompactSpace TopologyByExample.RigidDendrite :=
  propLogic0 _ _ fact143 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidDendrite)))
theorem fact174 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic49 _ _ _ _ fact150 fact173 fact160 (fun _ _ _ ↦ «conditional_rule.t2-totally-disconnected-weakly-locally-compact-implies-zero-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact175 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidDendrite) :=
  propLogic12 _ _ _ fact170 fact161 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RigidDendrite)))
theorem fact176 : ¬(TotallySeparatedSpace TopologyByExample.RigidDendrite) :=
  propLogic8 _ _ fact174 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidDendrite)))
theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidDendrite :=
  propLogic13 _ _ _ _ fact151 fact147 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidDendrite)))
theorem fact178 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact179 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact180 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact181 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact180 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact182 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact183 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic4 _ _ _ fact179 fact182 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact184 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact185 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic42 _ _ _ _ fact183 fact181 fact184 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact186 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact187 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic43 _ _ _ _ fact183 fact186 fact185 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact188 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic7 _ _ fact187 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact189 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact190 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact191 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact192 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact189 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact193 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact194 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared03
