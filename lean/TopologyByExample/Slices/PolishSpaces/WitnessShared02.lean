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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Theorems.AlexandrovSpaces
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
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
/-!
Generated shared intermediate witness facts (shard 02).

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
namespace TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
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
theorem fact8 : PerfectlyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact9 : CompletelyNormalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact8 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact10 : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact11 : SecondCountableTopology TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.SineInsertionConstruction.secondCountableTopology
theorem fact12 : TopologicalSpace.SeparableSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact13 : LocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic1 _ _ _ fact3 fact6 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact14 : ¬(LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.SineInsertionConstruction.not_locallyConnectedSpace
theorem fact15 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic96 _ _ _ _ _ _ fact7 fact12 fact10 fact13 fact14 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact16 : SigmaCompactSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact17 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space := inferInstance
theorem fact18 : T1Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact19 : TopologyByExample.HasCountableDispersionSet TopologyByExample.SineInsertionConstruction.Space := TopologyByExample.OpenProblemSpaceProperties.arclessDecomposableContinuum_hasCountableDispersionSet
theorem fact20 : TopologyByExample.DimAtMostOneSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic40 _ _ _ _ _ fact16 fact3 fact18 fact19 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact21 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact22 : TopologyByExample.CountableDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic5 _ _ _ _ fact21 fact11 fact3 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact23 : ¬(DiscreteTopology TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic6 _ _ fact14 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact24 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.SineInsertionConstruction.Space) := TopologyByExample.PolishSpaces.sineInsertion_not_embeddableInRealLine
theorem fact25 : ¬(Subsingleton TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact5 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact26 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic14 _ _ _ _ fact10 fact18 fact25 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact27 : T2Space TopologyByExample.SineInsertionConstruction.Space :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact28 : ¬(TotallyDisconnectedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic17 _ _ _ fact10 fact23 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact29 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic8 _ _ _ fact0 fact28 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact30 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic97 _ _ _ _ _ _ _ _ fact27 fact3 fact11 fact4 fact19 fact29 fact14 (fun _ _ _ _ _ _ h7 ↦ «conditional_rule.homogeneous-baire-cds-not-punctiform-implies-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (h7 := h7))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact31 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := by
  have h46 : (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) → (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) → (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.SineInsertionConstruction.Space
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space)
  have h45 : ¬(∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) := propLogic46 (PreconnectedSpace TopologyByExample.SineInsertionConstruction.Space) (∃ o : LinearOrder TopologyByExample.SineInsertionConstruction.Space, @OrderTopology TopologyByExample.SineInsertionConstruction.Space _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.SineInsertionConstruction.Space) fact10 fact14 h46
  exact h45
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ _ _ fact27 fact4 fact16 fact25 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact10 fact30 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic72 _ _ _ fact18 fact28 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic12 _ _ _ _ fact11 fact9 fact22 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic43 _ _ _ _ fact11 fact18 fact24 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact38 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact39 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact40 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact41 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact42 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact43 : BaireSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact40 fact42 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.CombSpace)))
theorem fact44 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact45 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact46 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact47 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic2 _ _ fact46 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact48 : ContractibleSpace TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_contractible
theorem fact49 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact50 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic4 _ _ _ fact40 fact49 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact51 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
theorem fact52 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ fact47 fact51 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.CombSpace)))
theorem fact53 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CombSpace) :=
  propLogic98 _ _ _ fact50 fact52 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (TopologyByExample.CombSpace)))
theorem fact54 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact55 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact56 : T1Space TopologyByExample.CombSpace :=
  propLogic2 _ _ fact55 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact57 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact58 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic40 _ _ _ _ _ fact54 fact42 fact56 fact57 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact59 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact58 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact60 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact59 fact50 fact42 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact61 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact62 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact61 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact63 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact64 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact65 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CombSpace) :=
  propLogic14 _ _ _ _ fact47 fact56 fact64 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact66 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact61 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact67 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact66 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact68 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h102 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h101 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic46 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact47 fact61 h102
  exact h101
theorem fact69 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact70 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CombSpace) :=
  propLogic41 _ _ _ _ _ fact55 fact43 fact54 fact48 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.CombSpace)))
theorem fact71 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact72 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact73 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact47 fact62 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact74 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic8 _ _ _ fact39 fact73 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact75 : ¬(TopologyByExample.RigidSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_rigid
theorem fact76 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CombSpace) :=
  propLogic72 _ _ _ fact56 fact73 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact77 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact78 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic16 _ _ _ fact71 fact64 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact79 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact80 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic17 _ _ _ fact47 fact67 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact81 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.isCompletelyMetrizableSpace
theorem fact82 : BaireSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.CompactCubes)))
theorem fact83 : CompactSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.compactSpace
theorem fact84 : TopologicalSpace.MetrizableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact81 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.CompactCubes)))
theorem fact85 : PerfectlyNormalSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact86 : CompletelyNormalSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CompactCubes)))
theorem fact87 : ¬(PreconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_preconnectedSpace
theorem fact88 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact89 : ¬(ContractibleSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact88 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact90 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_countableDenseHomogeneous
theorem fact91 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.countableDimensionalSpace
theorem fact92 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_finiteDimensional
theorem fact93 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact92 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact94 : ¬(LocallyConnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_locallyConnectedSpace
theorem fact95 : ¬(DiscreteTopology TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact94 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact96 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_embeddableInRealLine
theorem fact97 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact87 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CompactCubes)))
theorem fact98 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasCountableDispersionSet
theorem fact99 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_hasIsolatedPoint
theorem fact100 : SecondCountableTopology TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.secondCountableTopology
theorem fact101 : LindelofSpace TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact100 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact102 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := by
  have h146 : (SecondCountableTopology TopologyByExample.CompactCubes) → (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) := by
    clear * -
    let X : Type _ := TopologyByExample.CompactCubes
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.CompactCubes := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes)
  have h145 : ¬(∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) := propLogic9 (TopologyByExample.EmbeddableInRealLine TopologyByExample.CompactCubes) (∃ o : LinearOrder TopologyByExample.CompactCubes, @OrderTopology TopologyByExample.CompactCubes _ o.toPreorder) (SecondCountableTopology TopologyByExample.CompactCubes) fact100 fact96 h146
  exact h145
theorem fact103 : RegularSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact84 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CompactCubes)))
theorem fact104 : WeaklyLocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact105 : LocallyCompactSpace TopologyByExample.CompactCubes :=
  propLogic1 _ _ _ fact103 fact104 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CompactCubes)))
theorem fact106 : T2Space TopologyByExample.CompactCubes := TopologyByExample.CompactCubes.t2Space
theorem fact107 : SigmaCompactSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact83 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CompactCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition108 : Nonempty TopologyByExample.CompactCubes := by
  have h157 : Nonempty TopologyByExample.CompactCubes := inferInstance
  exact h157
theorem fact109 : ¬(Subsingleton TopologyByExample.CompactCubes) :=
  have _h158 : Nonempty TopologyByExample.CompactCubes := condition108
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.CompactCubes)))
theorem fact110 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.CompactCubes) :=
  propLogic15 _ _ _ _ _ fact106 fact82 fact107 fact109 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.CompactCubes)))
theorem fact111 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_punctiformSpace
theorem fact112 : ¬(TopologyByExample.RigidSpace TopologyByExample.CompactCubes) := TopologyByExample.CompactCubes.not_rigidSpace
theorem fact113 : T1Space TopologyByExample.CompactCubes :=
  propLogic2 _ _ fact106 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CompactCubes)))
theorem fact114 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CompactCubes) := TopologyByExample.PolishSpaces.compactCubes_not_totallyPathDisconnected
theorem fact115 : ¬(TotallyDisconnectedSpace TopologyByExample.CompactCubes) :=
  propLogic6 _ _ fact114 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact116 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.CompactCubes) :=
  propLogic72 _ _ _ fact113 fact115 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact117 : TopologicalSpace.SeparableSpace TopologyByExample.CompactCubes :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CompactCubes)))
theorem fact118 : ¬(TotallySeparatedSpace TopologyByExample.CompactCubes) :=
  propLogic7 _ _ fact115 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CompactCubes)))
theorem fact119 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.CompactCubes :=
  propLogic12 _ _ _ _ fact100 fact86 fact91 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.CompactCubes)))
theorem fact120 : ¬(ZeroDimensionalSpace TopologyByExample.CompactCubes) :=
  propLogic10 _ _ _ fact101 fact93 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.CompactCubes)))
theorem fact121 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact122 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact121 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact123 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact124 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact125 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact123 fact124 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact126 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact125 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact127 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact123 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact128 : PerfectlyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact129 : CompletelyNormalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact128 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact130 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact131 : SecondCountableTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact130 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact132 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) := TopologyByExample.OpenProblemSpaceProperties.countablePower_pseudoArc_not_weaklyInfiniteDimensional
theorem fact133 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic73 _ _ _ _ fact131 fact129 fact132 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact134 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact123 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact135 : RegularSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact134 («conditional_rule.countable-power-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact136 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic74 _ _ _ _ fact131 fact135 fact133 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact137 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ fact136 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact138 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact139 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact138 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact140 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic99 _ _ _ fact139 («conditional_rule.countable-power-not-cds-of-not-td» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition141 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h206 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h206
theorem fact142 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h207 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition141
  propLogic100 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact143 : WeaklyLocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic56 _ _ fact121 («conditional_rule.countable-power-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact144 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ _ fact135 fact143 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact145 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h214 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition141
  propLogic101 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact146 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact130 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact147 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact146 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact148 : SigmaCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic56 _ _ fact121 («conditional_rule.countable-power-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact149 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact150 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic52 _ _ fact149 («conditional_rule.countable-power-totally-path-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact151 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact152 : ¬(Finite ℕ) :=
  have h227 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h227
  (by
    let X := ℕ
    let h_infinite := h227
    exact (Infinite.not_finite))
theorem fact153 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic31 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact154 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact155 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact154 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact156 : ¬(CompactSpace ℕ) :=
  propLogic31 _ _ _ fact151 fact152 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact157 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact158 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h237 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h236 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact151 h237
    exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact159 : CompletelyNormalSpace ℕ := by
  first
  | infer_instance
  |
    have h238 : (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) → (CompletelyNormalSpace ℕ) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℕ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℕ)
    have h235 : CompletelyNormalSpace ℕ := propLogic2 (CompletelyNormalSpace ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact158 h238
    exact h235
theorem fact160 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact152 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact161 : ¬(PreconnectedSpace ℕ) :=
  propLogic31 _ _ _ fact151 fact160 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact162 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact161 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact163 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact162 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact164 : Countable ℕ :=
  have h248 : Countable ℕ := inferInstance
  let : Countable ℕ := h248
  (by
    let X := ℕ
    let h_countable := h248
    exact (inferInstance))
theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact166 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact167 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ)))
theorem fact168 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact169 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact168 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact170 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic11 _ _ _ fact166 fact156 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact171 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact172 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact173 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic64 _ _ _ fact172 fact154 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact174 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact155 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact175 : LindelofSpace ℕ :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
theorem fact176 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact177 : LocallyCompactSpace ℕ :=
  propLogic23 _ _ _ fact176 fact166 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact178 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact179 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic66 _ _ fact173 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact180 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact181 : T0Space ℕ :=
  propLogic0 _ _ fact172 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact182 : TotallySeparatedSpace ℕ :=
  propLogic23 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact183 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact184 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact185 : RegularSpace ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (ℕ)))
theorem fact186 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact187 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact166 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact188 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact189 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact190 : T2Space ℕ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact191 : T1Space ℕ :=
  propLogic2 _ _ fact190 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact192 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic20 _ _ _ fact164 fact191 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact193 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic12 _ _ _ _ fact187 fact159 fact167 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact194 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact151 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact195 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact196 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact195 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact197 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact198 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic6 _ _ fact197 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact199 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact200 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact201 : PerfectlyNormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact202 : CompletelyNormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact203 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact204 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact205 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact204 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact206 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact207 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact206 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact208 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ _ fact207 fact204 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact209 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact210 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact211 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact212 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic22 _ _ _ fact204 fact196 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact213 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact214 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact215 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic31 _ _ _ fact206 fact197 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact216 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact217 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic0 _ _ fact200 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact218 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact217 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact219 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact218 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact220 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic23 _ _ _ fact204 fact219 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact221 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact220 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact222 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic12 _ _ _ _ fact206 fact202 fact205 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact223 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact224 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact225 : CompactSpace Unit :=
  propLogic18 _ _ _ fact223 fact224 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact226 : Subsingleton Unit := inferInstance
theorem fact227 : DiscreteTopology Unit :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact228 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact229 : IndiscreteTopology Unit :=
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.subsingleton-implies-indiscrete» (X := (Unit)))
theorem fact230 : PerfectlyNormalSpace Unit :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (Unit)))
theorem fact231 : CompletelyNormalSpace Unit :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (Unit)))
theorem fact232 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact233 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact234 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact235 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact236 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact237 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition238 : Nonempty Unit := by
  have h368 : Nonempty Unit := inferInstance
  exact h368
theorem fact239 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h369 : Nonempty Unit := condition238
  propLogic2 _ _ fact226 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact240 : LocallyCompactSpace Unit :=
  propLogic3 _ _ _ fact234 fact225 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact241 : LocallyConnectedSpace Unit :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact242 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic66 _ _ fact239 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact243 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact244 : TopologyByExample.PunctiformSpace Unit :=
  propLogic102 _ _ _ fact224 fact243 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact245 : SecondCountableTopology Unit :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact246 : TopologicalSpace.SeparableSpace Unit :=
  propLogic0 _ _ fact245 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact247 : SigmaCompactSpace Unit :=
  propLogic0 _ _ fact225 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact248 : T2Space Unit :=
  propLogic0 _ _ fact234 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact249 : T1Space Unit :=
  propLogic2 _ _ fact248 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact250 : TotallyDisconnectedSpace Unit :=
  propLogic20 _ _ _ fact225 fact244 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact251 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic12 _ _ _ _ fact245 fact231 fact233 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact252 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact253 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact252 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact254 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact255 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact256 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact257 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact258 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact259 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact258 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact260 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact261 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact260 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact262 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact261 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact263 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact254 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact264 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact265 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic103 _ _ _ _ fact264 fact253 fact263 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact267 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic4 _ _ _ fact257 fact264 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact268 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact269 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic73 _ _ _ _ fact267 fact259 fact268 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact270 : RegularSpace TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RigidRealPower)))
theorem fact271 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic74 _ _ _ _ fact267 fact270 fact269 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact272 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact271 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact273 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic10 _ _ _ fact265 fact263 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact274 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact275 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact274 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact276 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact277 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact267 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact278 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic104 _ _ _ _ fact262 fact257 fact254 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact279 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact280 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition281 : Nonempty TopologyByExample.RigidRealPower := by
  have h434 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h434
theorem fact282 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h435 : Nonempty TopologyByExample.RigidRealPower := condition281
  propLogic7 _ _ fact276 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact283 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic16 _ _ _ fact261 fact282 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact284 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic6 _ _ fact283 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact285 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic31 _ _ _ fact267 fact254 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact286 : T0Space TopologyByExample.RigidRealPower :=
  propLogic0 _ _ fact252 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact287 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact274 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact288 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic7 _ _ fact287 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact289 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic17 _ _ _ fact277 fact254 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact290 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic16 _ _ _ fact286 fact288 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact291 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact292 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact293 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact294 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact293 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact295 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact296 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic4 _ _ _ fact292 fact295 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact297 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact298 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic73 _ _ _ _ fact296 fact294 fact297 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact299 : RegularSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.RSWSpace)))
theorem fact300 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic74 _ _ _ _ fact296 fact299 fact298 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact301 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact300 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact302 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact303 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact304 : TopologyByExample.HasCountableDispersionSet TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RSWSpace)))
theorem fact305 : TopologyByExample.HasIsolatedPoint TopologyByExample.RSWSpace := TopologyByExample.rswSpace_hasIsolatedPoint
theorem fact306 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RSWSpace) :=
  propLogic66 _ _ fact305 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (TopologyByExample.RSWSpace)))
theorem fact307 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact308 : ¬(TopologyByExample.RigidSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_rigid
theorem fact309 : T2Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact302 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact310 : T1Space TopologyByExample.RSWSpace :=
  propLogic2 _ _ fact309 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact311 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact312 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact7 fact126 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact313 : ¬(TopologyByExample.CountableDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact133 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact314 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact137 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact315 : ¬(DiscreteTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact23 («conditional_rule.sum-discrete» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact316 : ¬(TopologyByExample.EmbeddableInRealLine ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact24 («conditional_rule.sum-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact317 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact136 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact318 : ¬(TopologyByExample.HasCountableDispersionSet ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact140 («conditional_rule.sum-has-countable-dispersion-set» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact319 : ¬(TopologyByExample.HasIsolatedPoint ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic92 _ _ _ fact26 fact142 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact320 : LocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact13 fact144 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact321 : ¬(LocallyConnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact14 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact322 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact32 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact323 : ¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact33 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact324 : ¬(TopologyByExample.PunctiformSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact29 («conditional_rule.sum-punctiform» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact325 : ¬(TopologyByExample.RigidSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic105 _ _ _ fact145 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact326 : ¬(TopologyByExample.ScatteredSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact34 («conditional_rule.sum-scattered» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact327 : SecondCountableTopology ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact11 fact131 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact328 : TopologicalSpace.SeparableSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact12 fact147 («conditional_rule.sum-separable» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact329 : SigmaCompactSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact16 fact148 («conditional_rule.sum-sigma-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact330 : ¬(TotallyDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact28 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact331 : TopologyByExample.TotallyPathDisconnectedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact17 fact150 («conditional_rule.sum-totally-path-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact332 : ¬(TotallySeparatedSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact35 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact333 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic61 _ _ _ fact132 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
theorem fact334 : ¬(ZeroDimensionalSpace ((TopologyByExample.SineInsertionConstruction.Space) ⊕ (ℕ → TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact37 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)) (Y := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition335 : Nonempty (ℕ → Bool) := by
  have h529 : Nonempty (ℕ → Bool) := inferInstance
  exact h529
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition336 : Nonempty ℕ := by
  have h532 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h532
  have h531 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h532
    exact (inferInstance))
  exact h531
theorem fact337 : ¬(CompactSpace ((ℕ → Bool) × (ℕ))) :=
  have _h530 : Nonempty (ℕ → Bool) := condition335
  have _h533 : Nonempty ℕ := condition336
  propLogic59 _ _ _ fact156 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact338 : ¬(CompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic63 _ _ _ fact337 («conditional_rule.sum-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact339 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact340 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact341 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic52 _ _ fact340 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact342 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact341 fact157 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact343 : TopologicalSpace.IsCompletelyMetrizableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact342 fact125 («conditional_rule.sum-completely-metrizable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact344 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact345 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact344 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact346 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact345 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact347 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact346 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact348 : ¬(Subsingleton Bool) :=
  have h556 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h556
  (by
    let X := Bool
    let h_nontrivial := h556
    exact (not_subsingleton X))
theorem fact349 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic54 _ _ fact348 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact350 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic9 _ _ _ fact347 fact349 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact351 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (ℕ))) :=
  propLogic58 _ _ _ fact350 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact352 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact353 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact354 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic6 _ _ fact353 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact355 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact352 fact354 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact356 : ¬(TopologyByExample.HasIsolatedPoint (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic92 _ _ _ fact351 fact355 («conditional_rule.sum-has-isolated-point-clauses» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact357 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact358 : RegularSpace Bool :=
  propLogic0 _ _ fact357 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Bool)))
theorem fact359 : RegularSpace (ℕ → Bool) :=
  propLogic52 _ _ fact358 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact360 : Finite Bool :=
  have h577 : Finite Bool := inferInstance
  let : Finite Bool := h577
  (by
    let X := Bool
    let h_finite := h577
    exact (inferInstance))
theorem fact361 : CompactSpace Bool :=
  propLogic2 _ _ fact360 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact362 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic56 _ _ fact361 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact363 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic1 _ _ _ fact359 fact362 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (ℕ → Bool)))
theorem fact364 : LocallyCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact363 fact177 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact365 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ _ fact134 fact124 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact366 : LocallyCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact364 fact365 («conditional_rule.sum-locally-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact367 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact368 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact367 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact369 : SecondCountableTopology (ℕ → Bool) :=
  propLogic52 _ _ fact368 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact370 : SecondCountableTopology ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact369 fact187 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact371 : SecondCountableTopology (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact370 fact130 («conditional_rule.sum-second-countable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact372 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact368 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact373 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic52 _ _ fact372 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact374 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact373 fact188 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact375 : TopologicalSpace.SeparableSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact374 fact146 («conditional_rule.sum-separable» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact376 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic56 _ _ fact361 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact377 : SigmaCompactSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact376 fact189 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact378 : SigmaCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact379 : SigmaCompactSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact377 fact378 («conditional_rule.sum-sigma-compact» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact380 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact381 : TotallyDisconnectedSpace Bool :=
  propLogic60 _ _ _ _ fact361 fact367 fact380 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact382 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact381 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact383 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic52 _ _ fact382 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact384 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (ℕ)) :=
  propLogic18 _ _ _ fact383 fact192 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact385 : TopologyByExample.TotallyPathDisconnectedSpace (((ℕ → Bool) × (ℕ)) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic62 _ _ _ fact384 fact149 («conditional_rule.sum-totally-path-disconnected» (X := ((ℕ → Bool) × (ℕ))) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared02
