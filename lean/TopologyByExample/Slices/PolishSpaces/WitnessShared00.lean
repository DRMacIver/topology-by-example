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
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.ArclessDecomposableContinuum
public import TopologyByExample.Spaces.ArclessDecomposableProperties
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.Plane
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo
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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
open TopologyByExample.Slices.PolishSpaces.Witnesses.Core
theorem fact0 : CompactSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact1 : CountablyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact2 : TopologicalSpace.MetrizableSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact3 : RegularSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact4 : BaireSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact1 fact3 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact5 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_biconnected
theorem fact6 : WeaklyLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact7 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact2 fact6 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact8 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact9 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact10 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact11 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact12 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact13 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic2 _ _ _ _ _ _ fact7 fact10 fact8 fact11 fact12 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact15 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact16 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact18 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic4 _ _ _ _ _ fact14 fact3 fact16 fact17 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact18 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact20 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ _ _ fact19 fact9 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact12 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact23 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ _ fact8 fact16 fact23 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact25 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic9 _ _ _ fact8 fact21 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic10 _ _ _ fact0 fact26 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic11 _ _ _ _ _ _ _ _ fact25 fact3 fact9 fact4 fact17 fact27 fact12 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact29 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h42 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h41 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact8 fact12 h42
  exact h41
theorem fact30 : NormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic13 _ _ _ fact0 fact25 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact31 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ _ _ fact25 fact4 fact14 fact23 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact32 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ fact8 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic18 _ _ _ _ fact9 fact16 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact38 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact39 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact40 : CountablyCompactSpace Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Circle)))
theorem fact41 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact42 : RegularSpace Circle :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Circle)))
theorem fact43 : BaireSpace Circle :=
  propLogic1 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (Circle)))
theorem fact44 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact45 : WeaklyLocallyCompactSpace Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (Circle)))
theorem fact46 : TopologicalSpace.IsCompletelyMetrizableSpace Circle :=
  propLogic1 _ _ _ fact41 fact45 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Circle)))
theorem fact47 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact48 : PreconnectedSpace Circle :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact49 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact50 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact51 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact52 : TopologyByExample.FiniteDimensionalSpace Circle :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Circle)))
theorem fact53 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact54 : TopologicalSpace.SeparableSpace Circle :=
  propLogic17 _ _ _ fact53 fact39 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact55 : SecondCountableTopology Circle :=
  propLogic13 _ _ _ fact41 fact54 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact56 : TopologyByExample.CountableDimensionalSpace Circle :=
  propLogic5 _ _ _ _ fact52 fact55 fact42 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (Circle)))
theorem fact57 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact58 : ¬(DiscreteTopology Circle) :=
  propLogic6 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact59 : ¬(TopologyByExample.EmbeddableInRealLine Circle) := TopologyByExample.PolishSpaces.circle_not_embeddableInRealLine
theorem fact60 : TopologyByExample.EulerCharacteristicZeroSpace Circle := TopologyByExample.CWManifolds.circle_eulerCharacteristicZero
theorem fact61 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact62 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition63 : Nonempty Circle := by
  have h87 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h87
theorem fact64 : ¬(Subsingleton Circle) :=
  have _h88 : Nonempty Circle := condition63
  propLogic7 _ _ fact49 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact65 : ¬(TopologyByExample.FixedPointProperty Circle) :=
  propLogic10 _ _ _ fact37 fact64 (fun _ _ ↦ «conditional_rule.admits-topological-group-structure-fixed-point-property-implies-subsingleton» (X := (Circle)))
theorem fact66 : TopologyByExample.HasCountableDispersionSet Circle := TopologyByExample.PolishSpaces.circle_hasCountableDispersionSet
theorem fact67 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact68 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic19 _ _ _ fact67 fact58 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
theorem fact69 : TopologyByExample.LocallyArcConnectedSpace Circle := TopologyByExample.locallyArcConnectedSpace_circle
theorem fact70 : LocallyCompactSpace Circle :=
  propLogic17 _ _ _ fact53 fact39 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Circle)))
theorem fact71 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact72 : T2Space Circle :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact73 : NormalSpace Circle :=
  propLogic13 _ _ _ fact39 fact72 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Circle)))
theorem fact74 : ¬(TopologyByExample.NowhereLocallyCompactSpace Circle) := TopologyByExample.PolishSpaces.circle_not_nowhereLocallyCompact
theorem fact75 : PerfectlyNormalSpace Circle :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (Circle)))
theorem fact76 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact77 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic7 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact78 : ¬(TopologyByExample.ScatteredSpace Circle) :=
  propLogic20 _ _ _ fact69 fact58 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (Circle)))
theorem fact79 : SigmaCompactSpace Circle :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Circle)))
theorem fact80 : T1Space Circle :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact81 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact76 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact82 : ¬(TopologyByExample.TotallyPathDisconnectedSpace Circle) :=
  have _h116 : Nonempty Circle := condition63
  propLogic21 _ _ fact60 (fun _ ↦ «conditional_rule.nonempty-totally-path-disconnected-implies-not-euler-characteristic-zero» (X := (Circle)))
theorem fact83 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact81 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact84 : TopologyByExample.WeaklyInfiniteDimensionalSpace Circle :=
  propLogic17 _ _ _ fact73 fact52 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Circle)))
theorem fact85 : ¬(ZeroDimensionalSpace Circle) :=
  propLogic22 _ _ _ _ _ fact39 fact72 fact41 fact57 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-metrizable-zero-dimensional-implies-linearly-orderable» (X := (Circle)))
theorem fact86 : CompactSpace (OnePoint (ℕ)) :=
  propLogic23 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact87 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact88 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact89 : T2Space ℕ :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact90 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact91 : RegularSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ _ fact89 fact90 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact92 : T2Space (OnePoint (ℕ)) :=
  propLogic25 _ _ _ fact89 fact90 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact93 : Countable ℕ :=
  have h142 : Countable ℕ := inferInstance
  let : Countable ℕ := h142
  (by
    let X := ℕ
    let h_countable := h142
    exact (inferInstance))
theorem fact94 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic26 _ _ _ _ _ _ _ _ fact87 fact93 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact95 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact96 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ _ fact91 fact92 fact95 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact97 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact98 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ _ fact96 fact97 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact99 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact100 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact101 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact102 : LocallyCompactSpace ℕ :=
  propLogic27 _ _ _ fact100 fact101 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact103 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact104 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic28 _ _ _ _ fact99 fact103 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact105 : Countable (OnePoint (ℕ)) :=
  propLogic29 _ _ fact93 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact106 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact107 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic30 _ _ fact106 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact108 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact101 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact109 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic31 _ _ _ _ fact89 fact90 fact108 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact110 : ¬(Finite ℕ) :=
  have h172 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h172
  (by
    let X := ℕ
    let h_infinite := h172
    exact (Infinite.not_finite))
theorem fact111 : ¬(CompactSpace ℕ) :=
  propLogic32 _ _ _ fact87 fact110 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact112 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic33 _ _ fact111 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact113 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact108 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact114 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact113 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact115 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact116 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic34 _ _ _ _ _ _ _ _ fact115 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact117 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact118 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ fact117 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact119 : ¬(TopologyByExample.NowhereLocallyCompactSpace (OnePoint (ℕ))) :=
  propLogic35 _ _ _ _ _ _ _ _ («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact120 : TopologyByExample.HasIsolatedPoint (OnePoint (ℕ)) :=
  propLogic36 _ _ _ fact118 fact119 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-nowhere-locally-compact» (X := (OnePoint (ℕ))) (h2 := h2))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact121 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h192 : (((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder))) := by
      clear * -
      let X : Type _ := ℕ
      exact («conditional_rule.one-point-compactification-countable-discrete-linearly-orderable» (X := X) : ((Countable ℕ) → (DiscreteTopology ℕ) → (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder)))
    have h191 : ∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder := propLogic37 (Countable ℕ) (DiscreteTopology ℕ) (∃ o : LinearOrder (OnePoint (ℕ)), @OrderTopology (OnePoint (ℕ)) _ o.toPreorder) fact93 fact87 h192
    exact h191
theorem fact122 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic38 _ _ _ _ _ _ _ _ _ _ fact89 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact123 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact122 fact104 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact124 : T1Space ℕ :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact125 : T1Space (OnePoint (ℕ)) :=
  propLogic29 _ _ fact124 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact126 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact118 fact125 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact127 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic40 _ _ _ fact126 fact112 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact128 : NormalSpace (OnePoint (ℕ)) :=
  propLogic24 _ _ _ _ fact89 fact90 («conditional_rule.one-point-compactification-normal» (X := (ℕ)))
theorem fact129 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact130 : ¬(TopologyByExample.RigidSpace (OnePoint (ℕ))) :=
  propLogic41 _ _ _ _ fact118 fact125 fact112 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact131 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact132 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic29 _ _ fact131 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact133 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact134 : T0Space ℕ :=
  propLogic0 _ _ fact117 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact135 : T0Space (OnePoint (ℕ)) :=
  propLogic29 _ _ fact134 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact136 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic39 _ _ _ fact105 fact125 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact137 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact138 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic42 _ _ _ fact137 fact90 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact139 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic27 _ _ _ fact138 fact135 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact140 : TopologyByExample.FullyT4Space ℕ :=
  propLogic0 _ _ fact87 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact141 : NormalSpace ℕ :=
  propLogic0 _ _ fact140 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact142 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic17 _ _ _ fact141 fact113 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact143 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic43 _ _ _ _ fact89 fact90 fact142 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact144 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition145 : Nonempty ℝ := by
  have h238 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h238
theorem fact146 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h239 : Nonempty ℝ := condition145
  have _h240 : Nonempty ℝ := condition145
  propLogic44 _ _ fact144 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact147 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact148 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact147 fact147 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact149 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact150 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact151 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact152 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact151 fact151 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact153 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact154 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact155 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact156 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact157 : ¬(Subsingleton ℝ) :=
  have _h253 : Nonempty ℝ := condition145
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact158 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact155 fact157 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact159 : ¬(DiscreteTopology (ℝ × ℝ)) :=
  have _h256 : Nonempty ℝ := condition145
  propLogic33 _ _ fact158 («conditional_rule.product-discrete-first-factor» (X := (ℝ)) (Y := (ℝ)))
theorem fact160 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact161 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact162 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact163 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact164 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact163 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact165 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact166 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic19 _ _ _ fact165 fact158 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact167 : ¬(TopologyByExample.HasIsolatedPoint (ℝ × ℝ)) :=
  propLogic44 _ _ fact166 («conditional_rule.product-has-isolated-point» (X := (ℝ)) (Y := (ℝ)))
theorem fact168 : LocallyCompactSpace ℝ :=
  propLogic39 _ _ _ fact155 fact150 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact169 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact168 fact168 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact170 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact171 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact170 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact172 : LocallyConnectedSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact171 fact171 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact173 : TopologyByExample.RealcompactSpace ℝ := inferInstance
theorem fact174 : CompletelyRegularSpace ℝ :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.realcompact-implies-completely-regular» (X := (ℝ)))
theorem fact175 : RegularSpace ℝ :=
  propLogic0 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact176 : RegularSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact175 fact175 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact177 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact178 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact179 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic45 _ _ fact178 fact178 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact180 : NormalSpace (ℝ × ℝ) :=
  propLogic1 _ _ _ fact176 fact179 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact181 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact182 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℝ × ℝ)) :=
  propLogic46 _ _ fact181 fact181 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℝ)) (Y := (ℝ)))
theorem fact183 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact184 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h291 : Nonempty ℝ := condition145
  have _h292 : Nonempty ℝ := condition145
  propLogic47 _ _ fact183 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact185 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic48 _ _ _ fact150 fact183 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact186 : ¬(TopologyByExample.RigidSpace (ℝ × ℝ)) :=
  have _h297 : Nonempty ℝ := condition145
  have _h298 : Nonempty ℝ := condition145
  propLogic47 _ _ fact185 («conditional_rule.product-rigid-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact187 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact188 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact187 fact157 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact189 : ¬(TopologyByExample.ScatteredSpace (ℝ × ℝ)) :=
  have _h303 : Nonempty ℝ := condition145
  have _h304 : Nonempty ℝ := condition145
  propLogic44 _ _ fact188 («conditional_rule.product-scattered» (X := (ℝ)) (Y := (ℝ)))
theorem fact190 : SecondCountableTopology (ℝ × ℝ) :=
  propLogic45 _ _ fact177 fact177 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℝ)) (Y := (ℝ)))
theorem fact191 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact177 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact192 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact191 fact191 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact193 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact194 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact193 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact195 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic45 _ _ fact194 fact194 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact196 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact183 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact197 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h319 : Nonempty ℝ := condition145
  have _h320 : Nonempty ℝ := condition145
  propLogic44 _ _ fact196 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact198 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic15 _ _ _ fact154 fact157 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact199 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h325 : Nonempty ℝ := condition145
  have _h326 : Nonempty ℝ := condition145
  propLogic44 _ _ fact198 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact200 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact196 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact201 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h331 : Nonempty ℝ := condition145
  have _h332 : Nonempty ℝ := condition145
  propLogic44 _ _ fact200 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact202 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic17 _ _ _ fact180 fact161 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact203 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact144 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact204 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic9 _ _ _ fact155 fact203 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact205 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h341 : Nonempty ℝ := condition145
  have _h342 : Nonempty ℝ := condition145
  propLogic44 _ _ fact204 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact206 : CompactSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_compact
theorem fact207 : TopologicalSpace.MetrizableSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_metrizable
theorem fact208 : WeaklyLocallyCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact209 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PolCompactum :=
  propLogic1 _ _ _ fact207 fact208 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PolCompactum)))
theorem fact210 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDenseHomogeneous
theorem fact211 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.PolCompactum) := TopologyByExample.polCompactum_not_countableDimensional
theorem fact212 : TopologicalSpace.SeparableSpace TopologyByExample.PolCompactum :=
  propLogic49 _ _ fact210 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.PolCompactum)) (h1 := h1))
theorem fact213 : SecondCountableTopology TopologyByExample.PolCompactum :=
  propLogic13 _ _ _ fact207 fact212 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.PolCompactum)))
theorem fact214 : RegularSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PolCompactum)))
theorem fact215 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.PolCompactum) :=
  propLogic50 _ _ _ _ fact213 fact214 fact211 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact216 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.PolCompactum) :=
  propLogic6 _ _ fact215 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.PolCompactum)))
theorem fact217 : SigmaCompactSpace TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PolCompactum)))
theorem fact218 : T2Space TopologyByExample.PolCompactum :=
  propLogic0 _ _ fact207 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PolCompactum)))
theorem fact219 : T1Space TopologyByExample.PolCompactum :=
  propLogic3 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.PolCompactum)))
theorem fact220 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PolCompactum) :=
  propLogic51 _ _ _ _ _ fact217 fact214 fact219 fact216 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.PolCompactum)))
theorem fact221 : TopologyByExample.HasIsolatedPoint TopologyByExample.PolCompactum := TopologyByExample.polCompactum_hasIsolatedPoint
theorem fact222 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.PolCompactum := TopologyByExample.polCompactum_weaklyInfiniteDimensional
theorem fact223 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact224 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact226 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact227 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact228 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact229 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact230 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact231 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact223 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact232 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact233 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact234 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact235 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact236 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact237 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact238 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact237 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition239 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h380 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h380
theorem fact240 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h381 : Nonempty TopologyByExample.RationalTangentDisc := condition239
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact241 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ _ _ fact227 fact238 fact240 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact242 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact243 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact244 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact243 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact245 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact246 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact247 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact248 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact249 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact236 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact250 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ _ fact249 fact237 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact252 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic15 _ _ _ fact227 fact242 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact253 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic52 _ _ _ fact247 fact231 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact254 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact253 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact255 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact256 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic20 _ _ _ fact245 fact231 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact257 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic49 _ _ fact228 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact258 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic13 _ _ _ fact236 fact257 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact259 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact235 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact260 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact259 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact261 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic17 _ _ _ fact250 fact233 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact262 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic20 _ _ _ fact244 fact230 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact263 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact264 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h415 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h414 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact263 h415
    exact h414
theorem fact265 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact266 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact267 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic3 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact268 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact269 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact150 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact270 : T2Space ℝ :=
  propLogic0 _ _ fact266 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact271 : T1Space ℝ :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact272 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic53 _ _ _ _ fact177 fact264 fact151 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact273 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact144 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact274 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact275 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic29 _ _ fact147 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact276 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic29 _ _ fact155 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact277 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact278 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic55 _ _ _ _ _ fact270 fact198 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact279 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic56 _ _ _ _ _ fact270 fact198 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact280 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact279 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact281 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic57 _ _ fact157 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact282 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact283 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact284 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact285 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic58 _ _ fact284 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact286 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic3 _ _ fact165 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact287 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic59 _ _ _ fact144 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact288 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic60 _ _ _ fact171 fact155 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact198 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact290 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact289 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (ℕ → ℝ)))
theorem fact291 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact292 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic57 _ _ fact157 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact293 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic29 _ _ fact177 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact294 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic29 _ _ fact191 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact295 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic61 _ _ fact144 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact296 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact196 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact297 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact200 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact298 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact299 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic54 _ _ fact204 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact300 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact301 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact300 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact302 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact303 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact302 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact304 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact305 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact301 fact304 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact306 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact307 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic62 _ _ _ _ fact305 fact303 fact306 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact308 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact309 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact310 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact311 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact308 fact310 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact312 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic32 _ _ _ fact311 fact306 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact313 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact312 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact314 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact309 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact315 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact316 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact317 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic63 _ _ fact316 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact318 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact319 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact320 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact310 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact321 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact314 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact322 : Finite Bool :=
  have h506 : Finite Bool := inferInstance
  let : Finite Bool := h506
  (by
    let X := Bool
    let h_finite := h506
    exact (inferInstance))
theorem fact323 : CompactSpace Bool :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact324 : CompactSpace (ℕ → Bool) :=
  propLogic64 _ _ fact323 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact325 : CompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact324 fact323 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact326 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact327 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact328 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic64 _ _ fact327 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact329 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact328 fact327 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact330 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact331 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic64 _ _ fact330 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact332 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact333 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact334 : SecondCountableTopology (ℕ → Bool) :=
  propLogic64 _ _ fact333 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact335 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic39 _ _ _ fact326 fact322 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact336 : T1Space Bool :=
  propLogic0 _ _ fact335 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact337 : T1Space (ℕ → Bool) :=
  propLogic64 _ _ fact336 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact338 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact339 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact338 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact340 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact341 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact340 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact342 : ¬(Subsingleton Bool) :=
  have h542 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h542
  (by
    let X := Bool
    let h_nontrivial := h542
    exact (not_subsingleton X))
theorem fact343 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic57 _ _ fact342 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact344 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic19 _ _ _ fact341 fact343 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition345 : Nonempty (ℕ → Bool) := by
  have h545 : Nonempty (ℕ → Bool) := inferInstance
  exact h545
theorem fact346 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h546 : Nonempty (ℕ → Bool) := condition345
  propLogic66 _ _ _ _ _ _ fact324 fact331 fact334 fact337 fact344 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact347 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact348 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic67 _ _ _ fact346 fact347 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact349 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact326 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact350 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic68 _ _ _ fact349 fact338 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact351 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic69 _ _ _ fact350 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact352 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact322 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact353 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact352 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact354 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic70 _ _ _ fact353 fact323 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact355 : LocallyCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact354 fact353 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact356 : ¬(PreconnectedSpace Bool) :=
  propLogic32 _ _ _ fact326 fact342 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact357 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic71 _ _ _ fact356 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact358 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (Bool))) :=
  propLogic72 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact359 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact360 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic64 _ _ fact359 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact361 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact360 fact359 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact362 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic73 _ _ fact323 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact363 : SigmaCompactSpace Bool :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Bool)))
theorem fact364 : SigmaCompactSpace ((ℕ → Bool) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact362 fact363 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (Bool)))
theorem fact365 : CompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact39 fact324 («conditional_rule.sum-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact366 : TopologicalSpace.IsCompletelyMetrizableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact46 fact328 («conditional_rule.sum-completely-metrizable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact367 : TopologyByExample.CountableDenseHomogeneousSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic1 _ _ _ fact50 fact346 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact368 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact369 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact370 : TopologyByExample.CountableDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact56 fact369 («conditional_rule.sum-countable-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact371 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact372 : TopologyByExample.DimAtMostOneSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact51 fact371 («conditional_rule.sum-dim-at-most-one» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact373 : ¬(DiscreteTopology ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic75 _ _ _ fact343 («conditional_rule.sum-discrete» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact374 : ¬(TopologyByExample.EmbeddableInRealLine ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact59 («conditional_rule.sum-embeddable-in-real-line» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact375 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact371 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact376 : TopologyByExample.FiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact52 fact375 («conditional_rule.sum-finite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact377 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact378 : TopologyByExample.HasCountableDispersionSet ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact66 fact377 («conditional_rule.sum-has-countable-dispersion-set» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact379 : ¬(TopologyByExample.HasIsolatedPoint ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic77 _ _ _ fact68 fact344 («conditional_rule.sum-has-isolated-point-clauses» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact380 : ¬(∃ o : LinearOrder ((Circle) ⊕ (ℕ → Bool)), @OrderTopology ((Circle) ⊕ (ℕ → Bool)) _ o.toPreorder) :=
  propLogic78 _ _ _ _ _ fact39 fact324 fact57 («conditional_rule.sum-linearly-orderable-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact381 : LocallyCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact70 fact354 («conditional_rule.sum-locally-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact382 : ¬(LocallyConnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic75 _ _ _ fact357 («conditional_rule.sum-locally-connected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact383 : ¬(TopologyByExample.PunctiformSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact76 («conditional_rule.sum-punctiform» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact384 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic57 _ _ fact342 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact385 : ¬(TopologyByExample.ScatteredSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic75 _ _ _ fact384 («conditional_rule.sum-scattered» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact386 : SecondCountableTopology ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact55 fact334 («conditional_rule.sum-second-countable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact387 : TopologicalSpace.SeparableSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact54 fact360 («conditional_rule.sum-separable» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact388 : SigmaCompactSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact79 fact362 («conditional_rule.sum-sigma-compact» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact389 : T1Space ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact80 fact337 («conditional_rule.sum-t1» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact390 : ¬(TotallyDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact81 («conditional_rule.sum-totally-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact391 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact82 («conditional_rule.sum-totally-path-disconnected» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact392 : ¬(TotallySeparatedSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact83 («conditional_rule.sum-totally-separated» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact393 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact394 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h640 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h639 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact393 h640
    exact h639
theorem fact395 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic53 _ _ _ _ fact334 fact394 fact369 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact396 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((Circle) ⊕ (ℕ → Bool)) :=
  propLogic74 _ _ _ fact84 fact395 («conditional_rule.sum-weakly-infinite-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
theorem fact397 : ¬(ZeroDimensionalSpace ((Circle) ⊕ (ℕ → Bool))) :=
  propLogic76 _ _ _ fact85 («conditional_rule.sum-zero-dimensional» (X := (Circle)) (Y := (ℕ → Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
