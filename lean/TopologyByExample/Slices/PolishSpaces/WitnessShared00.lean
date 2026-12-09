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
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared base-space witness facts (shard 00).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact2 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact3 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact4 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact5 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact4 fact5 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact7 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact8 : CompletelyNormalSpace Circle :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Circle)))
theorem fact9 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact10 : PreconnectedSpace Circle :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact11 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact12 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact13 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact14 : RegularSpace Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact15 : T2Space Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact16 : T1Space Circle :=
  propLogic2 _ _ fact15 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace Circle :=
  propLogic3 _ _ _ _ _ fact13 fact14 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (Circle)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact20 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact21 : TopologyByExample.SigmaLocallyFiniteBase Circle :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (Circle)))
theorem fact22 : SecondCountableTopology Circle :=
  propLogic4 _ _ _ fact20 fact21 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (Circle)))
theorem fact23 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact19 fact22 fact14 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact24 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact25 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ _ fact3 fact24 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (Circle)))
theorem fact26 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact27 : ¬(Subsingleton Circle) :=
  have _h39 : Nonempty Circle := TopologyByExample.Circle.nonempty
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic8 _ _ _ fact0 fact27 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact29 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact30 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic9 _ _ _ fact29 fact25 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact31 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact32 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact33 : LocallyCompactSpace Circle :=
  propLogic1 _ _ _ fact14 fact5 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Circle)))
theorem fact34 : LocallyPathConnectedSpace Circle :=
  propLogic0 _ _ fact32 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Circle)))
theorem fact35 : LocallyConnectedSpace Circle :=
  propLogic2 _ _ fact34 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Circle)))
theorem fact36 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact37 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact38 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic8 _ _ _ fact29 fact27 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (Circle)))
theorem fact39 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic10 _ _ _ fact32 fact25 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact40 : TopologicalSpace.SeparableSpace Circle :=
  propLogic0 _ _ fact22 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Circle)))
theorem fact41 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact37 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact42 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  propLogic11 _ _ _ fact34 fact25 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (Circle)))
theorem fact43 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact44 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic12 _ _ _ _ fact22 fact8 fact23 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact45 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic13 _ _ _ _ _ fact3 fact15 fact4 fact31 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact46 : TopologyByExample.ArcConnectedSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.arcConnectedSpace
theorem fact47 : CompactSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.instCompactSpace
theorem fact48 : CountablyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact49 : TopologicalSpace.MetrizableSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.ClosedInfiniteBroom.metrizableSpace
theorem fact50 : RegularSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact51 : BaireSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact48 fact50 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact52 : WeaklyLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact53 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic1 _ _ _ fact49 fact52 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact54 : TopologyByExample.FixedPointProperty TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_fixedPointProperty
theorem fact55 : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact54 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact56 : ContractibleSpace TopologyByExample.ClosedInfiniteBroom := TopologyByExample.PolishSpaces.closedInfiniteBroom_contractible
theorem fact57 : ¬(LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.ClosedInfiniteBroom.not_locallyConnectedSpace
theorem fact58 : ¬(DiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact59 : T2Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact60 : T1Space TopologyByExample.ClosedInfiniteBroom :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact61 : ¬(Subsingleton TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact62 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.ClosedInfiniteBroom) :=
  propLogic15 _ _ _ _ fact55 fact60 fact61 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact63 : ¬(LocallyPathConnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact57 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact64 : ¬(IndiscreteTopology TopologyByExample.ClosedInfiniteBroom) :=
  propLogic14 _ _ fact63 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact65 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := by
  have h95 : (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) → (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) → (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) := by
    clear * - 
    let X : Type _ := TopologyByExample.ClosedInfiniteBroom
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.ClosedInfiniteBroom := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom)
  have h94 : ¬(∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) := propLogic6 (PreconnectedSpace TopologyByExample.ClosedInfiniteBroom) (∃ o : LinearOrder TopologyByExample.ClosedInfiniteBroom, @OrderTopology TopologyByExample.ClosedInfiniteBroom _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.ClosedInfiniteBroom) fact55 fact57 h95
  exact h94
theorem fact66 : SigmaCompactSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact47 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact67 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic16 _ _ _ _ _ fact59 fact51 fact66 fact56 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact68 : TopologyByExample.PathPreconnectedSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact69 : ¬(TotallyDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact70 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic18 _ _ _ _ fact47 fact59 fact69 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact71 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedInfiniteBroom) := TopologyByExample.PolishSpaces.closedInfiniteBroom_not_rigid
theorem fact72 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic19 _ _ _ fact60 fact69 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact73 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact74 : SecondCountableTopology TopologyByExample.ClosedInfiniteBroom :=
  propLogic4 _ _ _ fact48 fact73 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact75 : TopologicalSpace.SeparableSpace TopologyByExample.ClosedInfiniteBroom :=
  propLogic0 _ _ fact74 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact76 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic20 _ _ _ fact68 fact61 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact77 : ¬(TotallySeparatedSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic7 _ _ fact69 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.ClosedInfiniteBroom) :=
  propLogic17 _ _ _ fact55 fact64 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedInfiniteBroom)))
theorem fact79 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact80 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact81 : CompactSpace Unit :=
  propLogic21 _ _ _ fact79 fact80 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact82 : Subsingleton Unit := inferInstance
theorem fact83 : DiscreteTopology Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact84 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact85 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact86 : PerfectlyNormalSpace Unit :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact87 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact88 : PreconnectedSpace Unit :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
theorem fact89 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact90 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact91 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact92 : Finite Unit :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact93 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact94 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
theorem fact95 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h147 : Nonempty Unit := inferInstance
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact96 : LocallyCompactSpace Unit :=
  propLogic22 _ _ _ fact88 fact80 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (Unit)))
theorem fact97 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Unit)))
theorem fact98 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic23 _ _ fact95 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact99 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact100 : TopologyByExample.PunctiformSpace Unit :=
  propLogic24 _ _ _ fact80 fact99 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact101 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Unit)))
theorem fact102 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact103 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact104 : TopologyByExample.TotallyPathDisconnectedSpace Unit :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (Unit)))
theorem fact105 : T1Space Unit :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (Unit)))
theorem fact106 : TotallyDisconnectedSpace Unit :=
  propLogic4 _ _ _ fact80 fact104 (fun _ _ ↦ «conditional_rule.embeddable-in-real-line-tpd-implies-td» (X := (Unit)))
theorem fact107 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic12 _ _ _ _ fact101 fact87 fact90 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact108 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact109 : CountablyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact110 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact111 : RegularSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact112 : BaireSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ _ fact109 fact111 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact113 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact114 : WeaklyLocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact115 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ _ fact110 fact114 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact116 : PerfectlyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact117 : CompletelyNormalSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact118 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact119 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic2 _ _ fact118 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact120 : ¬(ContractibleSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_contractible
theorem fact121 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_finiteDimensional
theorem fact122 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact123 : SecondCountableTopology TopologyByExample.RealProjectivePlane :=
  propLogic4 _ _ _ fact109 fact122 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact124 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic5 _ _ _ _ fact121 fact123 fact111 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact125 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_dimAtMostOne
theorem fact126 : ¬(Finite TopologyByExample.RealProjectivePlane) := TopologyByExample.RealProjectivePlane.not_finite
theorem fact127 : ¬(DiscreteTopology TopologyByExample.RealProjectivePlane) :=
  propLogic6 _ _ _ fact108 fact126 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact128 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact129 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RealProjectivePlane) :=
  propLogic14 _ _ fact128 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact130 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact131 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact132 : ¬(∃ o : LinearOrder TopologyByExample.RealProjectivePlane, @OrderTopology TopologyByExample.RealProjectivePlane _ o.toPreorder) := TopologyByExample.CompactHausdorff.realProjectivePlane_not_linearlyOrderable
theorem fact133 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.locallyArcConnectedSpace
theorem fact134 : LocallyCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ _ fact111 fact114 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact135 : LocallyPathConnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact133 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact136 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact110 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact137 : SigmaCompactSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact138 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RealProjectivePlane) :=
  propLogic16 _ _ _ _ _ fact136 fact112 fact137 fact130 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-fixed-point-property» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact139 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact140 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RealProjectivePlane) :=
  propLogic18 _ _ _ _ fact108 fact136 fact139 (fun _ _ _ ↦ «conditional_rule.compact-t2-punctiform-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact141 : ¬(Subsingleton TopologyByExample.RealProjectivePlane) :=
  have _h215 : Nonempty TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.nonempty
  propLogic7 _ _ fact120 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact142 : ¬(TopologyByExample.RigidSpace TopologyByExample.RealProjectivePlane) :=
  propLogic8 _ _ _ fact131 fact141 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact143 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RealProjectivePlane) :=
  propLogic10 _ _ _ fact133 fact127 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact144 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact145 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic11 _ _ _ fact135 fact127 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact146 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact139 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact147 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RealProjectivePlane :=
  propLogic12 _ _ _ _ fact123 fact117 fact124 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact148 : ¬(ZeroDimensionalSpace TopologyByExample.RealProjectivePlane) :=
  propLogic13 _ _ _ _ _ fact108 fact136 fact110 fact132 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact149 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact150 : BaireSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact149 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.RigidRealPower)))
theorem fact151 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact152 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact153 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact149 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact154 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact155 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact156 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact157 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact158 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact157 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact159 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact151 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact160 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact161 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact160 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact162 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic4 _ _ _ fact153 fact160 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact163 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact164 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact165 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h253 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  propLogic7 _ _ fact164 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact166 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic19 _ _ _ fact163 fact165 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact167 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic25 _ _ _ _ _ fact158 fact162 fact150 fact166 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (TopologyByExample.RigidRealPower)))
theorem fact168 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact169 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic26 _ _ _ _ fact162 fact155 fact168 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact170 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact171 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic27 _ _ _ _ fact162 fact170 fact169 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact172 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact171 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact173 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact161 fact159 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact174 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact175 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact174 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact176 : ¬(IndiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact177 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact162 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact178 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact177 fact151 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact179 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact178 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact180 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
theorem fact182 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic20 _ _ _ fact157 fact165 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact183 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic14 _ _ fact182 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact184 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic28 _ _ _ fact162 fact151 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact185 : T2Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact186 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact174 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact187 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact186 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact188 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact158 fact176 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.RigidRealPower)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
