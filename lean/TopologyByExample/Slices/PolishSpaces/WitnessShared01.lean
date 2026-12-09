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
public import TopologyByExample.Spaces.Brooms
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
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
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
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
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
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
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
public import TopologyByExample.Theorems.ManifoldArcs
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact1 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact2 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact3 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact4 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact5 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact2 fact4 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic13 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact8 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact9 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact8 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact10 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact11 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact12 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact11 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact13 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact14 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact15 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact12 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact16 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic29 _ _ _ _ fact9 fact14 fact15 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact17 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact11 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact18 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic6 _ _ fact17 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact19 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h28 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h27 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact9 fact11 h28
  exact h27
theorem fact20 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact1 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact21 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic62 _ _ _ _ _ fact13 fact5 fact20 fact10 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact22 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact23 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact9 fact12 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact24 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic50 _ _ _ _ fact1 fact13 fact23 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact25 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact26 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic63 _ _ _ fact14 fact23 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact27 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact3 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact28 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic21 _ _ _ fact2 fact27 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact30 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic36 _ _ _ fact22 fact15 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact31 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic5 _ _ fact23 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact32 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic31 _ _ _ fact9 fact18 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact33 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact34 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact35 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact36 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact37 : RegularSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact38 : BaireSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact35 fact37 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact39 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact40 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact36 fact39 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact41 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact42 : CompletelyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CombSpace)))
theorem fact43 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact44 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact43 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact45 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact46 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact47 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic21 _ _ _ fact35 fact46 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact48 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact49 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic64 _ _ _ _ _ fact44 fact47 fact38 fact48 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact50 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact51 : T2Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact36 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact52 : T1Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact53 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact54 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic20 _ _ _ _ _ fact50 fact37 fact52 fact53 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact55 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact56 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic22 _ _ _ _ fact55 fact47 fact37 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact57 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact58 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact59 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact60 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic29 _ _ _ _ fact44 fact52 fact60 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact62 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact57 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact63 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact62 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact64 : TopologyByExample.KCSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact65 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h100 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h99 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic23 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact44 fact57 h100
  exact h99
theorem fact66 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact37 fact39 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact67 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic62 _ _ _ _ _ fact51 fact38 fact50 fact45 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact68 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact33 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact69 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic31 _ _ _ fact44 fact58 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact70 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic50 _ _ _ _ fact34 fact51 fact69 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact71 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic63 _ _ _ fact52 fact69 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact73 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact74 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic36 _ _ _ fact68 fact60 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact75 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic5 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact76 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic19 _ _ _ _ fact47 fact42 fact56 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact77 : TopologyByExample.WellFilteredSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact64 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.CombSpace)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic31 _ _ _ fact44 fact63 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact79 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact80 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact81 : CompactSpace Unit :=
  propLogic39 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact82 : Subsingleton Unit := inferInstance
theorem fact83 : DiscreteTopology Unit :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact85 : IndiscreteTopology Unit :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact86 : PerfectlyNormalSpace Unit :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact87 : CompletelyNormalSpace Unit :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact88 : PreconnectedSpace Unit :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact90 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact91 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact92 : Finite Unit :=
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact93 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic2 _ _ fact91 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact94 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact95 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h152 : Nonempty Unit := inferInstance
  propLogic0 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact96 : LocallyCompactSpace Unit :=
  propLogic34 _ _ _ fact88 fact80 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact97 : LocallyConnectedSpace Unit :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic65 _ _ fact95 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact99 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact100 : TopologyByExample.PunctiformSpace Unit :=
  propLogic66 _ _ _ fact80 fact99 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact101 : SecondCountableTopology Unit :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact102 : TopologicalSpace.SeparableSpace Unit :=
  propLogic2 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact103 : SigmaCompactSpace Unit :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact104 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact105 : T1Space Unit :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact106 : TotallyDisconnectedSpace Unit :=
  propLogic21 _ _ _ fact80 fact104 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic19 _ _ _ _ fact101 fact87 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact108 : TopologyByExample.AdmitsTopologicalGroupStructure (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_admitsTopologicalGroupStructure
theorem fact109 : TopologyByExample.BihomogeneousSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ × ℝ)))
theorem fact110 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact111 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h179 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h180 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact110 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact112 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact113 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact112 fact112 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact114 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic2 _ _ fact112 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact115 : TopologicalSpace.MetrizableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact114 fact114 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact116 : PerfectlyNormalSpace (ℝ × ℝ) :=
  propLogic2 _ _ fact115 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℝ × ℝ)))
theorem fact117 : CompletelyNormalSpace (ℝ × ℝ) :=
  propLogic0 _ _ fact116 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℝ × ℝ)))
theorem fact118 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact119 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact120 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact121 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact120 fact120 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact122 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact123 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact124 : PreconnectedSpace ℝ :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact125 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact126 : ¬(Subsingleton ℝ) :=
  have _h201 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic5 _ _ fact125 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact127 : ¬(DiscreteTopology ℝ) :=
  propLogic23 _ _ _ fact124 fact126 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact128 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h204 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic67 _ _ fact127 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact130 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact131 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact132 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact133 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic2 _ _ fact132 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact134 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact135 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic8 _ _ _ fact134 fact127 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact136 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic61 _ _ fact135 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact137 : TopologyByExample.HomogeneousSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact134 fact134 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℝ)) (Y := (ℝ)))
theorem fact138 : LocallyCompactSpace ℝ :=
  propLogic34 _ _ _ fact124 fact119 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact139 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact138 fact138 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact140 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact141 : LocallyConnectedSpace ℝ :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact142 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact141 fact141 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact143 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact144 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic68 _ _ fact143 fact143 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact145 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact146 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h227 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h228 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic60 _ _ fact145 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact147 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic38 _ _ _ fact119 fact145 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact148 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h233 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h234 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic60 _ _ fact147 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact149 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact150 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact149 fact126 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact151 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h239 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h240 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact150 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact152 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact153 : SigmaCompactSpace ℝ :=
  propLogic0 _ _ fact152 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact154 : LindelofSpace ℝ :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (ℝ)))
theorem fact155 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic37 _ _ _ fact114 fact154 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (ℝ)))
theorem fact156 : SecondCountableTopology ℝ :=
  propLogic21 _ _ _ fact114 fact155 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (ℝ)))
theorem fact157 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic56 _ _ fact156 fact156 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact158 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact155 fact155 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact159 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic56 _ _ fact153 fact153 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact160 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic5 _ _ fact145 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact161 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h259 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h260 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact160 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact162 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic36 _ _ _ fact123 fact126 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact163 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h265 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h266 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact162 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact164 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic5 _ _ fact160 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact165 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h271 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h272 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact164 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact166 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic19 _ _ _ _ fact157 fact117 fact121 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact167 : ¬(IndiscreteTopology ℝ) :=
  propLogic5 _ _ fact110 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact168 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic31 _ _ _ fact124 fact167 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact169 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h281 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  have _h282 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  propLogic61 _ _ fact168 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact170 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact171 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact172 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact173 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact171 fact172 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact174 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact175 : CountablyCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact176 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.PolCompactum)))
theorem fact177 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic21 _ _ _ fact175 fact176 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact178 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact179 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic69 _ _ _ _ fact177 fact178 fact174 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact180 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact179 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact181 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact170 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact182 : T2Space TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact171 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact183 : T1Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic70 _ _ _ _ _ fact181 fact178 fact183 fact180 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact185 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact186 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic2 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PolCompactum)))
theorem fact187 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact189 : BaireSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact188 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact190 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact191 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact192 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact188 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact193 : PerfectlyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact194 : CompletelyNormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact195 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact196 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact197 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact198 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact199 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact190 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact200 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact201 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact202 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact203 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact204 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact205 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact204 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact206 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h330 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  propLogic5 _ _ fact202 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic29 _ _ _ _ fact196 fact205 fact206 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact208 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact209 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact210 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact211 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact212 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact210 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact213 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact212 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact214 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic25 _ _ _ fact212 fact199 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact216 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact217 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact218 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact210 fact199 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact219 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic37 _ _ _ fact192 fact209 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact220 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic21 _ _ _ fact192 fact219 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact221 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact203 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact222 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic5 _ _ fact221 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact223 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic19 _ _ _ _ fact220 fact194 fact197 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact224 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ fact209 fact198 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact225 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact226 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact227 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact228 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact229 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact226 fact228 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact230 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact231 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact232 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact227 fact231 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact233 : PerfectlyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact234 : CompletelyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact233 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact235 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact236 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact237 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
theorem fact238 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact239 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact240 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic21 _ _ _ fact226 fact239 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact241 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic22 _ _ _ _ fact238 fact240 fact228 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact242 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact243 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
theorem fact244 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic23 _ _ _ fact225 fact243 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ fact245 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact247 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact248 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact249 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact250 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact251 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic13 _ _ _ fact228 fact231 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact252 : LocallyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact250 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact253 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact254 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact255 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic62 _ _ _ _ _ fact253 fact229 fact254 fact247 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact256 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact257 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic50 _ _ _ _ fact225 fact253 fact256 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact258 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h401 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic5 _ _ fact237 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact259 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic10 _ _ _ fact248 fact258 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact260 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic24 _ _ _ fact250 fact244 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact261 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact262 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic25 _ _ _ fact252 fact244 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact263 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic5 _ _ fact256 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact264 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic19 _ _ _ _ fact240 fact234 fact241 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact265 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic26 _ _ _ _ _ fact225 fact253 fact227 fact249 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact266 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact267 : BaireSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidRealPower)))
theorem fact268 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact269 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact270 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact266 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact271 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact272 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact271 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact273 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact274 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact275 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact274 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact276 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact268 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact277 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact278 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic0 _ _ fact277 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact279 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic21 _ _ _ fact270 fact277 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact280 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact281 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact282 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h439 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic5 _ _ fact281 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact283 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic63 _ _ _ fact280 fact282 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact284 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic64 _ _ _ _ _ fact275 fact279 fact267 fact283 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
theorem fact285 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact286 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic71 _ _ _ _ fact279 fact272 fact285 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact287 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact288 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic69 _ _ _ _ fact279 fact287 fact286 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact289 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact288 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact290 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic24 _ _ _ fact278 fact276 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact291 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact292 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact291 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact293 : ¬(IndiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact269 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact294 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact279 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact295 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic31 _ _ _ fact294 fact268 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact296 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact295 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact297 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact298 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact299 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic36 _ _ _ fact274 fact282 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact300 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact299 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact301 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ _ fact279 fact268 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact302 : T2Space TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact270 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact303 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact291 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact304 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic5 _ _ fact303 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact305 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic31 _ _ _ fact275 fact293 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.RigidRealPower)))
theorem fact306 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact307 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact306 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact308 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact309 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact308 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact310 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact311 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic21 _ _ _ fact307 fact310 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact312 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact313 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic71 _ _ _ _ fact311 fact309 fact312 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact314 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact307 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact315 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic69 _ _ _ _ fact311 fact314 fact313 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact316 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact315 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact317 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact318 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact319 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact320 : T2Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact321 : T1Space TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact320 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact322 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact318 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared01
