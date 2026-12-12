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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Spaces.CountableBouquetOfCircles
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HilbertCube
public import TopologyByExample.Spaces.IntegerBroom
public import TopologyByExample.Spaces.MetricFan
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealPower
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CWSums
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CombBroomArcs
public import TopologyByExample.Theorems.CompactHausdorffBatch2Harvest
public import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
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
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesKeller
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSmallStrata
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition31 : Nonempty TopologyByExample.SineInsertionConstruction.Space := by
  have h46 : Nonempty TopologyByExample.SineInsertionConstruction.Space := inferInstance
  exact h46
theorem fact32 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SineInsertionConstruction.Space) :=
  have _h47 : Nonempty TopologyByExample.SineInsertionConstruction.Space := condition31
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic15 _ _ _ fact8 fact28 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact34 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic16 _ _ _ fact16 fact26 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact35 : ¬(TotallySeparatedSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic7 _ _ fact26 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact36 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.SineInsertionConstruction.Space :=
  propLogic17 _ _ _ fact30 fact19 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact37 : ¬(ZeroDimensionalSpace TopologyByExample.SineInsertionConstruction.Space) :=
  propLogic18 _ _ _ _ fact9 fact16 fact22 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.SineInsertionConstruction.Space)))
theorem fact38 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact39 : ¬(Finite ℕ) :=
  have h62 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h62
  (by
    let X := ℕ
    let h_infinite := h62
    exact (Infinite.not_finite))
theorem fact40 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic19 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact41 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact42 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact43 : ¬(CompactSpace ℕ) :=
  propLogic19 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact44 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact45 : CompletelyRegularSpace ℕ :=
  propLogic0 _ _ fact41 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact46 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact47 : ¬(PreconnectedSpace ℕ) :=
  propLogic19 _ _ _ fact38 fact46 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact48 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic7 _ _ fact47 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact49 : ¬(ContractibleSpace ℕ) :=
  propLogic6 _ _ fact48 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact50 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact51 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact52 : LocallyCompactSpace ℕ :=
  propLogic20 _ _ _ fact50 fact51 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact53 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic3 _ _ fact52 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact54 : Countable ℕ :=
  have h87 : Countable ℕ := inferInstance
  let : Countable ℕ := h87
  (by
    let X := ℕ
    let h_countable := h87
    exact (inferInstance))
theorem fact55 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic3 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact56 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact57 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic3 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact58 : ExtremallyDisconnected ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (ℕ)))
theorem fact59 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact60 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic21 _ _ _ fact51 fact43 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact61 : TopologyByExample.FullyT4Space ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact62 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact63 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact64 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic22 _ _ _ fact63 fact41 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact65 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic10 _ _ _ fact38 fact46 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact66 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact42 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact67 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact68 : T2Space ℕ :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact69 : TopologyByExample.KCSpace ℕ :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact70 : LindelofSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact71 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h121 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h120 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic0 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact38 h121
    exact h120
theorem fact72 : NormalSpace ℕ :=
  propLogic0 _ _ fact61 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact73 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition74 : Nonempty ℕ := by
  have h128 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h128
  have h127 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h128
    exact (inferInstance))
  exact h127
theorem fact75 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  have _h129 : Nonempty ℕ := condition74
  propLogic14 _ _ fact73 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact76 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact77 : T0Space ℕ :=
  propLogic0 _ _ fact63 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact78 : TotallySeparatedSpace ℕ :=
  propLogic20 _ _ _ fact76 fact77 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact79 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact80 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact81 : RegularSpace ℕ :=
  propLogic0 _ _ fact45 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact82 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic7 _ _ fact40 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact83 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact51 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact84 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact85 : TopologyByExample.SequentiallyDiscreteSpace ℕ :=
  propLogic13 _ _ _ fact58 fact68 (fun _ _ ↦ «conditional_rule.extremally-disconnected-t2-implies-sequentially-discrete» (X := (ℕ)))
theorem fact86 : SigmaCompactSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact87 : T1Space ℕ :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact88 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.sequentially-discrete-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact89 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic17 _ _ _ fact72 fact59 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact90 : TopologyByExample.BihomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_bihomogeneous
theorem fact91 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact92 : CompactSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact91 («conditional_rule.countable-power-compact» (X := (unitInterval)))
theorem fact93 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact94 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact95 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic1 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact96 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact95 («conditional_rule.countable-power-completely-metrizable» (X := (unitInterval)))
theorem fact97 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact98 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact97 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact99 : PreconnectedSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact98 («conditional_rule.countable-power-connected» (X := (unitInterval)))
theorem fact100 : ContractibleSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_contractible
theorem fact101 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → unitInterval) := TopologyByExample.PolishSpaces.hilbertCube_countableDenseHomogeneous
theorem fact102 : T2Space unitInterval :=
  propLogic0 _ _ fact93 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact103 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact104 : LocallyPathConnectedSpace unitInterval :=
  propLogic0 _ _ fact103 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact105 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact106 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact107 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic21 _ _ _ fact104 fact106 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact108 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → unitInterval)) :=
  propLogic24 _ _ _ _ _ fact102 fact107 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact109 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → unitInterval)) :=
  propLogic25 _ _ _ _ _ fact102 fact107 («conditional_rule.countable-power-closed-arc-dimension» (X := (unitInterval)))
theorem fact110 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → unitInterval)) :=
  propLogic6 _ _ fact109 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → unitInterval)))
theorem fact111 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact112 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact111 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact113 : ¬(DiscreteTopology (ℕ → unitInterval)) :=
  propLogic26 _ _ fact112 («conditional_rule.countable-power-discrete» (X := (unitInterval)))
theorem fact114 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_embeddableInRealLine
theorem fact115 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_hasCountableDispersionSet
theorem fact116 : TopologyByExample.HomogeneousSpace (ℕ → unitInterval) :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ → unitInterval)))
theorem fact117 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → unitInterval)) :=
  propLogic27 _ _ _ fact116 fact113 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact118 : ¬(∃ o : LinearOrder (ℕ → unitInterval), @OrderTopology (ℕ → unitInterval) _ o.toPreorder) := TopologyByExample.CompactHausdorff.hilbertCube_not_linearlyOrderable
theorem fact119 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact120 : LocallyCompactSpace unitInterval :=
  propLogic17 _ _ _ fact119 fact91 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact121 : LocallyCompactSpace (ℕ → unitInterval) :=
  propLogic28 _ _ _ fact120 fact91 («conditional_rule.countable-power-locally-compact» (X := (unitInterval)))
theorem fact122 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ fact119 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact123 : LocallyConnectedSpace (ℕ → unitInterval) :=
  propLogic28 _ _ _ fact122 fact98 («conditional_rule.countable-power-locally-connected» (X := (unitInterval)))
theorem fact124 : WeaklyLocallyCompactSpace (ℕ → unitInterval) :=
  propLogic29 _ _ fact91 («conditional_rule.countable-power-weakly-locally-compact» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition125 : Nonempty (ℕ → unitInterval) := by
  have h204 : Nonempty (ℕ → unitInterval) := inferInstance
  exact h204
theorem fact126 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → unitInterval)) :=
  have _h205 : Nonempty (ℕ → unitInterval) := condition125
  propLogic14 _ _ fact124 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → unitInterval)))
theorem fact127 : TopologyByExample.ArcConnectedSpace unitInterval := TopologyByExample.arcConnectedSpace_unitInterval
theorem fact128 : TopologyByExample.PathPreconnectedSpace unitInterval :=
  propLogic0 _ _ fact127 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (unitInterval)))
theorem fact129 : TopologyByExample.PathPreconnectedSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact128 («conditional_rule.countable-power-path-connected» (X := (unitInterval)))
theorem fact130 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact131 : ¬(TopologyByExample.PunctiformSpace (ℕ → unitInterval)) :=
  propLogic30 _ _ fact130 («conditional_rule.countable-power-punctiform-reflection» (X := (unitInterval)))
theorem fact132 : ¬(TopologyByExample.RigidSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.hilbertCube_not_rigid
theorem fact133 : ¬(TopologyByExample.ScatteredSpace (ℕ → unitInterval)) :=
  propLogic26 _ _ fact112 («conditional_rule.countable-power-scattered» (X := (unitInterval)))
theorem fact134 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact135 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact134 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact136 : SecondCountableTopology (ℕ → unitInterval) :=
  propLogic23 _ _ fact135 («conditional_rule.countable-power-second-countable» (X := (unitInterval)))
theorem fact137 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic31 _ _ fact105 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact138 : TopologicalSpace.SeparableSpace (ℕ → unitInterval) :=
  propLogic23 _ _ fact137 («conditional_rule.countable-power-separable» (X := (unitInterval)))
theorem fact139 : SigmaCompactSpace (ℕ → unitInterval) :=
  propLogic29 _ _ fact91 («conditional_rule.countable-power-sigma-compact» (X := (unitInterval)))
theorem fact140 : ¬(Subsingleton (ℕ → unitInterval)) :=
  propLogic7 _ _ fact113 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (ℕ → unitInterval)))
theorem fact141 : T2Space (ℕ → unitInterval) :=
  propLogic23 _ _ fact102 («conditional_rule.countable-power-t2» (X := (unitInterval)))
theorem fact142 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact130 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact143 : ¬(TotallyDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ fact142 («conditional_rule.countable-power-totally-disconnected» (X := (unitInterval)))
theorem fact144 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ fact107 («conditional_rule.countable-power-totally-path-disconnected» (X := (unitInterval)))
theorem fact145 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact142 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact146 : ¬(TotallySeparatedSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ fact145 («conditional_rule.countable-power-totally-separated» (X := (unitInterval)))
theorem fact147 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → unitInterval)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_hilbertCube
theorem fact148 : T1Space unitInterval :=
  propLogic3 _ _ fact102 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact149 : T0Space unitInterval :=
  propLogic3 _ _ fact148 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact150 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic15 _ _ _ fact149 fact145 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact151 : ¬(ZeroDimensionalSpace (ℕ → unitInterval)) :=
  propLogic32 _ _ fact150 («conditional_rule.countable-power-zero-dimensional» (X := (unitInterval)))
theorem fact152 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact44 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact153 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_completelyMetrizable
theorem fact154 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact155 : BaireSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic3 _ _ fact154 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := ((ℕ → ℕ) × (TopologyByExample.RSWSpace))))
theorem fact156 : TopologicalSpace.MetrizableSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact153 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RSWSpace)))
theorem fact157 : TopologicalSpace.SeparableSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_separable
theorem fact158 : SecondCountableTopology TopologyByExample.RSWSpace :=
  propLogic13 _ _ _ fact156 fact157 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RSWSpace)))
theorem fact159 : PerfectlyNormalSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact160 : CompletelyNormalSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact159 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact161 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RSWSpace) := TopologyByExample.rswSpace_not_weaklyInfiniteDimensional
theorem fact162 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic34 _ _ _ _ fact158 fact160 fact161 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition163 : Nonempty (ℕ → ℕ) := by
  have h264 : Nonempty (ℕ → ℕ) := inferInstance
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition164 : Nonempty TopologyByExample.RSWSpace := by
  have h266 : Nonempty TopologyByExample.RSWSpace := @Nontrivial.to_nonempty _ (not_subsingleton_iff_nontrivial.mp fun _ ↦ TopologyByExample.rswSpace_not_connected inferInstance)
  exact h266
theorem fact165 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h265 : Nonempty (ℕ → ℕ) := condition163
  have _h267 : Nonempty TopologyByExample.RSWSpace := condition164
  propLogic35 _ _ _ fact162 («conditional_rule.product-countable-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact166 : ParacompactSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact156 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RSWSpace)))
theorem fact167 : TotallySeparatedSpace TopologyByExample.RSWSpace := TopologyByExample.rswSpace_totallySeparated
theorem fact168 : T2Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RSWSpace)))
theorem fact169 : NormalSpace TopologyByExample.RSWSpace :=
  propLogic1 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RSWSpace)))
theorem fact170 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RSWSpace) :=
  propLogic19 _ _ _ fact169 fact161 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact171 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RSWSpace) :=
  propLogic6 _ _ fact170 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RSWSpace)))
theorem fact172 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h280 : Nonempty (ℕ → ℕ) := condition163
  have _h281 : Nonempty TopologyByExample.RSWSpace := condition164
  propLogic35 _ _ _ fact171 («conditional_rule.product-dim-at-most-one-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact173 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h284 : Nonempty (ℕ → ℕ) := condition163
  have _h285 : Nonempty TopologyByExample.RSWSpace := condition164
  propLogic35 _ _ _ fact170 («conditional_rule.product-finite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact174 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic36 _ _ _ _ fact43 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
theorem fact175 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℕ)) :=
  propLogic37 _ _ fact174 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℕ)))
theorem fact176 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  propLogic38 _ _ _ fact175 («conditional_rule.product-has-isolated-point» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact177 : TopologyByExample.PunctiformSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.countable-power-punctiform» (X := (ℕ)))
theorem fact178 : TotallyDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact167 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact179 : TopologyByExample.PunctiformSpace TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact178 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (TopologyByExample.RSWSpace)))
theorem fact180 : TopologyByExample.PunctiformSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact177 fact179 (fun _ _ ↦ «conditional_rule.product-punctiform-preserves» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact181 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic23 _ _ fact83 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact182 : SecondCountableTopology ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact181 fact158 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact183 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact84 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact184 : TopologicalSpace.SeparableSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact183 fact157 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact185 : T1Space (ℕ → ℕ) :=
  propLogic23 _ _ fact87 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact186 : T1Space TopologyByExample.RSWSpace :=
  propLogic3 _ _ fact168 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RSWSpace)))
theorem fact187 : T1Space ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact185 fact186 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact188 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact79 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact189 : TotallyDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact188 fact178 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact190 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℕ) :=
  propLogic23 _ _ fact88 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℕ)))
theorem fact191 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RSWSpace :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.RSWSpace)))
theorem fact192 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace)) :=
  propLogic33 _ _ _ fact190 fact191 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact193 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → ℕ) × (TopologyByExample.RSWSpace))) :=
  have _h326 : Nonempty (ℕ → ℕ) := condition163
  have _h327 : Nonempty TopologyByExample.RSWSpace := condition164
  propLogic35 _ _ _ fact161 («conditional_rule.product-weakly-infinite-dimensional-reflects» (X := (ℕ → ℕ)) (Y := (TopologyByExample.RSWSpace)))
theorem fact194 : Finite Bool :=
  have h333 : Finite Bool := inferInstance
  let : Finite Bool := h333
  (by
    let X := Bool
    let h_finite := h333
    exact (inferInstance))
theorem fact195 : CompactSpace Bool :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact196 : CompactSpace (ℕ → Bool) :=
  propLogic23 _ _ fact195 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact197 : CompactSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.instCompactSpace
theorem fact198 : CompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact196 fact197 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact199 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact200 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact201 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact200 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact202 : TopologicalSpace.MetrizableSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.metrizableSpace
theorem fact203 : WeaklyLocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact204 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact202 fact203 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.CombSpace)))
theorem fact205 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact201 fact204 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact206 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact207 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic3 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact208 : TotallyDisconnectedSpace Bool :=
  propLogic39 _ _ _ _ fact195 fact206 fact207 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact209 : TotallyDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact208 («conditional_rule.countable-power-totally-disconnected» (X := (Bool)))
theorem fact210 : SecondCountableTopology Bool :=
  propLogic0 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact211 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact212 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic23 _ _ fact211 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact213 : TopologyByExample.FixedPointProperty TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_fixedPointProperty
theorem fact214 : PreconnectedSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ fact213 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (TopologyByExample.CombSpace)))
theorem fact215 : CountablyCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.CombSpace)))
theorem fact216 : TopologyByExample.SigmaLocallyFiniteBase TopologyByExample.CombSpace :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-sigma-locally-finite-base» (X := (TopologyByExample.CombSpace)))
theorem fact217 : SecondCountableTopology TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact215 fact216 (fun _ _ ↦ «conditional_rule.countably-compact-sigma-locally-finite-base-implies-second-countable» (X := (TopologyByExample.CombSpace)))
theorem fact218 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_homogeneous
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition219 : Nonempty (ℕ → Bool) := by
  have h369 : Nonempty (ℕ → Bool) := inferInstance
  exact h369
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition220 : Nonempty TopologyByExample.CombSpace := by
  have h371 : Nonempty TopologyByExample.CombSpace := inferInstance
  exact h371
theorem fact221 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h370 : Nonempty (ℕ → Bool) := condition219
  have _h372 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic40 _ _ _ _ _ _ _ _ _ _ _ _ fact209 fact212 fact214 fact217 fact218 («conditional_rule.product-td-connected-symmetry» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact222 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact223 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact224 : SigmaCompactSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.CombSpace)))
theorem fact225 : RegularSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.CombSpace)))
theorem fact226 : T2Space TopologyByExample.CombSpace :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.CombSpace)))
theorem fact227 : T1Space TopologyByExample.CombSpace :=
  propLogic3 _ _ fact226 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CombSpace)))
theorem fact228 : TopologyByExample.HasCountableDispersionSet TopologyByExample.CombSpace := TopologyByExample.PolishSpaces.combSpace_hasCountableDispersionSet
theorem fact229 : TopologyByExample.DimAtMostOneSpace TopologyByExample.CombSpace :=
  propLogic4 _ _ _ _ _ fact224 fact225 fact227 fact228 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.CombSpace)))
theorem fact230 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact229 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact231 : TopologyByExample.CountableDimensionalSpace TopologyByExample.CombSpace :=
  propLogic5 _ _ _ _ fact230 fact217 fact225 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.CombSpace)))
theorem fact232 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact223 fact231 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact233 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact234 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic23 _ _ fact233 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact235 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic41 _ _ _ _ _ _ _ _ fact196 fact234 fact197 fact229 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact236 : ¬(Subsingleton Bool) :=
  have h401 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h401
  (by
    let X := Bool
    let h_nontrivial := h401
    exact (not_subsingleton X))
theorem fact237 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic26 _ _ fact236 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact238 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h403 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic42 _ _ fact237 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact239 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.CombSpace) := TopologyByExample.PolishSpaces.combSpace_not_embeddableInRealLine
theorem fact240 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h406 : Nonempty (ℕ → Bool) := condition219
  have _h407 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic35 _ _ _ fact239 («conditional_rule.product-embeddable-in-real-line-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact241 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic43 _ _ _ _ _ _ _ _ fact196 fact234 fact197 fact230 («conditional_rule.product-dimension-discrete-or-compact-zd» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact242 : BaireSpace (ℕ → Bool) :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact243 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact244 : T2Space Bool :=
  propLogic0 _ _ fact243 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact245 : T1Space Bool :=
  propLogic3 _ _ fact244 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact246 : T1Space (ℕ → Bool) :=
  propLogic23 _ _ fact245 («conditional_rule.countable-power-t1» (X := (Bool)))
theorem fact247 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact248 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact249 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic0 _ _ fact248 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact250 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact249 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact251 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic27 _ _ _ fact250 fact237 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact252 : ¬(LocallyConnectedSpace TopologyByExample.CombSpace) := TopologyByExample.CombSpace.not_locallyConnectedSpace
theorem fact253 : ¬(DiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact252 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact254 : ¬(TotallyDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact214 fact253 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact255 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h434 : Nonempty (ℕ → Bool) := condition219
  have _h435 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic44 _ _ _ _ _ _ _ _ _ _ _ _ _ fact242 fact246 fact251 fact254 («conditional_rule.product-cds-polish-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact256 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  propLogic38 _ _ _ fact251 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact257 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := by
  have h441 : (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) → (PreconnectedSpace TopologyByExample.CombSpace) → (LocallyConnectedSpace TopologyByExample.CombSpace) := by
    clear * -
    let X : Type _ := TopologyByExample.CombSpace
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.CombSpace := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.CombSpace)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.CombSpace)
  have h440 : ¬(∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) := propLogic12 (PreconnectedSpace TopologyByExample.CombSpace) (∃ o : LinearOrder TopologyByExample.CombSpace, @OrderTopology TopologyByExample.CombSpace _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.CombSpace) fact214 fact252 h441
  exact h440
theorem fact258 : ¬(∃ o : LinearOrder ((ℕ → Bool) × (TopologyByExample.CombSpace)), @OrderTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) _ o.toPreorder) :=
  have _h442 : Nonempty (ℕ → Bool) := condition219
  have _h443 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic45 _ _ _ _ _ fact197 fact257 («conditional_rule.product-linearly-orderable-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact259 : AlexandrovDiscrete Bool :=
  propLogic3 _ _ fact194 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact260 : LocallyCompactSpace Bool :=
  propLogic0 _ _ fact259 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact261 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic28 _ _ _ fact260 fact195 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact262 : LocallyCompactSpace TopologyByExample.CombSpace :=
  propLogic1 _ _ _ fact225 fact203 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CombSpace)))
theorem fact263 : LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact261 fact262 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact264 : ¬(PreconnectedSpace Bool) :=
  propLogic19 _ _ _ fact199 fact236 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact265 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic46 _ _ _ fact264 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact266 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h460 : Nonempty (ℕ → Bool) := condition219
  have _h461 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic38 _ _ _ fact265 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact267 : CompletelyRegularSpace Bool :=
  propLogic0 _ _ fact247 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (Bool)))
theorem fact268 : RegularSpace Bool :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Bool)))
theorem fact269 : RegularSpace (ℕ → Bool) :=
  propLogic23 _ _ fact268 («conditional_rule.countable-power-regular» (X := (Bool)))
theorem fact270 : SecondCountableTopology (ℕ → Bool) :=
  propLogic23 _ _ fact210 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact271 : NormalSpace TopologyByExample.CombSpace :=
  propLogic13 _ _ _ fact197 fact226 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (TopologyByExample.CombSpace)))
theorem fact272 : PerfectlyNormalSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CombSpace)))
theorem fact273 : TopologyByExample.CountablyParacompactSpace TopologyByExample.CombSpace :=
  propLogic3 _ _ fact272 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.CombSpace)))
theorem fact274 : NormalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic47 _ _ _ _ _ _ _ _ _ _ _ fact196 fact269 fact270 fact271 fact273 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact275 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.CombSpace) :=
  propLogic10 _ _ _ fact197 fact254 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact276 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h482 : Nonempty (ℕ → Bool) := condition219
  have _h483 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic35 _ _ _ fact275 («conditional_rule.product-punctiform-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact277 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic26 _ _ fact236 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact278 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h488 : Nonempty (ℕ → Bool) := condition219
  have _h489 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic38 _ _ _ fact277 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact279 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact270 fact217 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact280 : TopologicalSpace.SeparableSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact217 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.CombSpace)))
theorem fact281 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact212 fact280 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact282 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact195 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact283 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic33 _ _ _ fact282 fact224 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact284 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h502 : Nonempty (ℕ → Bool) := condition219
  have _h503 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic48 _ _ _ fact254 («conditional_rule.product-totally-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact285 : TopologyByExample.ArcConnectedSpace TopologyByExample.CombSpace := TopologyByExample.CombSpace.arcConnectedSpace
theorem fact286 : TopologyByExample.PathPreconnectedSpace TopologyByExample.CombSpace :=
  propLogic0 _ _ fact285 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact287 : ¬(Subsingleton TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact253 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.CombSpace)))
theorem fact288 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.CombSpace) :=
  propLogic15 _ _ _ fact286 fact287 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.CombSpace)))
theorem fact289 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h512 : Nonempty (ℕ → Bool) := condition219
  have _h513 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic48 _ _ _ fact288 («conditional_rule.product-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact290 : ¬(TotallySeparatedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CombSpace)))
theorem fact291 : ¬(TotallySeparatedSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h518 : Nonempty (ℕ → Bool) := condition219
  have _h519 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic48 _ _ _ fact290 («conditional_rule.product-totally-separated» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact292 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace)) :=
  propLogic17 _ _ _ fact274 fact241 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.CombSpace))))
theorem fact293 : ¬(LocallyPathConnectedSpace TopologyByExample.CombSpace) :=
  propLogic7 _ _ fact252 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.CombSpace)))
theorem fact294 : ¬(IndiscreteTopology TopologyByExample.CombSpace) :=
  propLogic6 _ _ fact293 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (TopologyByExample.CombSpace)))
theorem fact295 : ¬(ZeroDimensionalSpace TopologyByExample.CombSpace) :=
  propLogic9 _ _ _ fact214 fact294 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CombSpace)))
theorem fact296 : ¬(ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.CombSpace))) :=
  have _h530 : Nonempty (ℕ → Bool) := condition219
  have _h531 : Nonempty TopologyByExample.CombSpace := condition220
  propLogic48 _ _ _ fact295 («conditional_rule.product-zero-dimensional» (X := (ℕ → Bool)) (Y := (TopologyByExample.CombSpace)))
theorem fact297 : ¬(WeaklyLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.MetricFan.not_weaklyLocallyCompactSpace
theorem fact298 : ¬(CompactSpace TopologyByExample.MetricFan) :=
  propLogic6 _ _ fact297 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition299 : Nonempty TopologyByExample.MetricFan := by
  have h537 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h537
theorem fact300 : ¬(CompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h536 : Nonempty (ℕ → Bool) := condition219
  have _h538 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic48 _ _ _ fact298 («conditional_rule.product-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact301 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.MetricFan := TopologyByExample.MetricFan.instAlmostDiscreteSpace
theorem fact302 : TopologyByExample.ScatteredSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.MetricFan)))
theorem fact303 : TopologicalSpace.MetrizableSpace TopologyByExample.MetricFan := inferInstance
theorem fact304 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.MetricFan :=
  propLogic33 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-completely-metrizable» (X := (TopologyByExample.MetricFan)))
theorem fact305 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact201 fact304 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact306 : Countable TopologyByExample.MetricFan := inferInstance
theorem fact307 : SigmaCompactSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.MetricFan)))
theorem fact308 : SigmaCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact282 fact307 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact309 : FirstCountableTopology TopologyByExample.MetricFan :=
  propLogic3 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.MetricFan)))
theorem fact310 : SecondCountableTopology TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact306 fact309 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.MetricFan)))
theorem fact311 : SecondCountableTopology ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact270 fact310 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact312 : T2Space (ℕ → Bool) :=
  propLogic23 _ _ fact244 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact313 : T2Space TopologyByExample.MetricFan :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.MetricFan)))
theorem fact314 : T2Space ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact312 fact313 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact315 : ¬(LocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_locallyCompact
theorem fact316 : ¬(LocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h564 : Nonempty (ℕ → Bool) := condition219
  have _h565 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic35 _ _ _ fact315 («conditional_rule.product-locally-compact-factors» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact317 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic50 _ _ _ _ _ fact308 fact311 fact314 fact316 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-second-countable-t2-cdh-implies-locally-compact» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact318 : TopologyByExample.CountableDimensionalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact319 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact223 fact318 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact320 : LindelofSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (TopologyByExample.MetricFan)))
theorem fact321 : LindelofSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic51 _ _ _ _ _ fact196 fact320 («conditional_rule.product-lindelof-compact-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact322 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic17 _ _ _ fact302 fact303 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
theorem fact323 : ZeroDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact234 fact322 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact324 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic1 _ _ _ fact321 fact323 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact325 : ¬(DiscreteTopology ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h583 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic42 _ _ fact237 («conditional_rule.product-discrete-first-factor» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact326 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact327 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic38 _ _ _ fact251 («conditional_rule.product-has-isolated-point» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact328 : ¬(LocallyConnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h590 : Nonempty (ℕ → Bool) := condition219
  have _h591 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic38 _ _ _ fact265 («conditional_rule.product-locally-connected» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact329 : CompletelyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact301 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.MetricFan)))
theorem fact330 : NormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact329 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.MetricFan)))
theorem fact331 : PerfectlyNormalSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact303 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.MetricFan)))
theorem fact332 : TopologyByExample.CountablyParacompactSpace TopologyByExample.MetricFan :=
  propLogic3 _ _ fact331 (fun _ ↦ «conditional_rule.perfectly-normal-implies-countably-paracompact» (X := (TopologyByExample.MetricFan)))
theorem fact333 : NormalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic47 _ _ _ _ _ _ _ _ _ _ _ fact196 fact269 fact270 fact330 fact332 («conditional_rule.product-normal-compact-regular-second-countable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact334 : WeaklyLocallyCompactSpace (ℕ → Bool) :=
  propLogic29 _ _ fact195 («conditional_rule.countable-power-weakly-locally-compact» (X := (Bool)))
theorem fact335 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  have _h607 : Nonempty (ℕ → Bool) := condition219
  propLogic14 _ _ fact334 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (ℕ → Bool)))
theorem fact336 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.MetricFan) := TopologyByExample.PolishSpaces.metricFan_not_nowhereLocallyCompact
theorem fact337 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  propLogic52 _ _ _ fact335 fact336 («conditional_rule.product-nowhere-locally-compact-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact338 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ _ _ fact234 fact201 fact270 fact237 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
theorem fact339 : ¬(TopologyByExample.RigidSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h613 : Nonempty (ℕ → Bool) := condition219
  have _h614 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic54 _ _ _ fact338 («conditional_rule.product-rigid-reflects» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact340 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) × (TopologyByExample.MetricFan))) :=
  have _h617 : Nonempty (ℕ → Bool) := condition219
  have _h618 : Nonempty TopologyByExample.MetricFan := condition299
  propLogic38 _ _ _ fact277 («conditional_rule.product-scattered» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact341 : TopologicalSpace.SeparableSpace TopologyByExample.MetricFan :=
  propLogic0 _ _ fact306 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.MetricFan)))
theorem fact342 : TopologicalSpace.SeparableSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact212 fact341 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact343 : T1Space TopologyByExample.MetricFan :=
  propLogic3 _ _ fact313 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.MetricFan)))
theorem fact344 : TotallyDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact302 fact343 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact345 : TotallyDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact209 fact344 (fun _ _ ↦ «conditional_rule.product-totally-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact346 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic0 _ _ fact208 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact347 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic23 _ _ fact346 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact348 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.MetricFan :=
  propLogic49 _ _ _ fact306 fact343 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.MetricFan)))
theorem fact349 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic33 _ _ _ fact347 fact348 (fun _ _ ↦ «conditional_rule.product-totally-path-disconnected.forward» (X := (ℕ → Bool)) (Y := (TopologyByExample.MetricFan)))
theorem fact350 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) × (TopologyByExample.MetricFan)) :=
  propLogic17 _ _ _ fact333 fact326 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := ((ℕ → Bool) × (TopologyByExample.MetricFan))))
theorem fact351 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact352 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact353 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact354 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact355 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact356 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact357 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact358 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact359 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact351 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact360 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact361 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact362 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact363 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact364 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact353 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact365 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact366 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact365 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition367 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h654 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h654
theorem fact368 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h655 : Nonempty TopologyByExample.RationalTangentDisc := condition367
  propLogic7 _ _ fact362 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact369 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic8 _ _ _ _ fact355 fact366 fact368 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact370 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact371 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact370 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact372 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact373 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact374 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact372 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact375 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic3 _ _ fact374 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact376 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic0 _ _ fact364 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact377 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ _ fact376 fact365 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact378 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact379 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic21 _ _ _ fact374 fact359 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact380 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ fact379 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact381 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact382 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic55 _ _ _ fact372 fact359 (fun _ _ ↦ «conditional_rule.locally-arc-connected-scattered-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact383 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic31 _ _ fact356 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact384 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic13 _ _ _ fact364 fact383 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact385 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact363 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact386 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic7 _ _ fact385 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact387 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic17 _ _ _ fact377 fact361 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact388 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic55 _ _ _ fact371 fact358 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact389 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact390 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact391 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact392 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact393 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact394 : ∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder := TopologyByExample.PolishSpaces.realLine_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact395 : CompletelyNormalSpace ℝ := by
  first
  | infer_instance
  |
    have h689 : (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) → (CompletelyNormalSpace ℝ) := by
      clear * -
      let X : Type _ := ℝ
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace ℝ)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace ℝ)
    have h688 : CompletelyNormalSpace ℝ := propLogic3 (CompletelyNormalSpace ℝ) (∃ o : LinearOrder ℝ, @OrderTopology ℝ _ o.toPreorder) fact394 h689
    exact h688
theorem fact396 : CompletelyRegularSpace ℝ :=
  propLogic0 _ _ fact389 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact397 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact398 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact397 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact399 : TopologyByExample.CountableDenseHomogeneousSpace ℝ := TopologyByExample.PolishSpaces.realLine_countableDenseHomogeneous
theorem fact400 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact401 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact402 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact403 : TopologyByExample.DimAtMostOneSpace ℝ :=
  propLogic3 _ _ fact400 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℝ)))
theorem fact404 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition405 : Nonempty ℝ := by
  have h700 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h700
theorem fact406 : ¬(Subsingleton ℝ) :=
  have _h701 : Nonempty ℝ := condition405
  propLogic7 _ _ fact404 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact407 : ¬(DiscreteTopology ℝ) :=
  propLogic12 _ _ _ fact398 fact406 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact408 : TopologyByExample.FiniteDimensionalSpace ℝ :=
  propLogic0 _ _ fact403 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℝ)))
theorem fact409 : TopologyByExample.HasCountableDispersionSet ℝ :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℝ)))
theorem fact410 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact391 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact411 : ¬(TopologyByExample.HasIsolatedPoint ℝ) :=
  propLogic27 _ _ _ fact410 fact407 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℝ)))
theorem fact412 : ¬(IndiscreteTopology ℝ) :=
  propLogic7 _ _ fact392 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact413 : LocallyCompactSpace ℝ :=
  propLogic49 _ _ _ fact398 fact400 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact414 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact415 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact414 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact416 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_nowhereLocallyCompact
theorem fact417 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact418 : RegularSpace ℝ :=
  propLogic0 _ _ fact396 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact419 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic56 _ _ _ fact400 fact417 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact420 : ¬(TopologyByExample.ScatteredSpace ℝ) :=
  propLogic10 _ _ _ fact390 fact406 (fun _ _ ↦ «conditional_rule.arc-connected-scattered-implies-subsingleton» (X := (ℝ)))
theorem fact421 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact400 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact422 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact423 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact424 : SigmaCompactSpace ℝ :=
  propLogic3 _ _ fact423 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact425 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic0 _ _ fact421 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact426 : T2Space ℝ :=
  propLogic0 _ _ fact402 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact427 : T1Space ℝ :=
  propLogic3 _ _ fact426 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact428 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact417 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact429 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic15 _ _ _ fact397 fact406 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact430 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact428 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact431 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℝ :=
  propLogic57 _ _ _ _ fact421 fact395 fact401 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℝ)))
theorem fact432 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic9 _ _ _ fact398 fact412 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact433 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_admitsTopologicalGroupStructure
theorem fact434 : TopologyByExample.BihomogeneousSpace (ℕ → ℝ) :=
  propLogic0 _ _ fact433 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℝ)))
theorem fact435 : ¬(CompactSpace (ℕ → ℝ)) :=
  propLogic58 _ _ fact392 («conditional_rule.countable-power-compact» (X := (ℝ)))
theorem fact436 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℝ)) := TopologyByExample.HomeoGroups.realPower_not_compactOpenHomeoGroup
theorem fact437 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℝ) :=
  propLogic59 _ _ fact393 («conditional_rule.countable-power-completely-metrizable» (X := (ℝ)))
theorem fact438 : PreconnectedSpace (ℕ → ℝ) :=
  propLogic59 _ _ fact398 («conditional_rule.countable-power-connected» (X := (ℝ)))
theorem fact439 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_countableDenseHomogeneous
theorem fact440 : ¬(TopologyByExample.CountableDimensionalSpace (ℕ → ℝ)) :=
  propLogic24 _ _ _ _ _ fact426 fact429 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact441 : ¬(TopologyByExample.FiniteDimensionalSpace (ℕ → ℝ)) :=
  propLogic25 _ _ _ _ _ fact426 fact429 («conditional_rule.countable-power-closed-arc-dimension» (X := (ℝ)))
theorem fact442 : ¬(TopologyByExample.DimAtMostOneSpace (ℕ → ℝ)) :=
  propLogic6 _ _ fact441 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → ℝ)))
theorem fact443 : ¬(DiscreteTopology (ℕ → ℝ)) :=
  propLogic26 _ _ fact406 («conditional_rule.countable-power-discrete» (X := (ℝ)))
theorem fact444 : ¬(TopologyByExample.EmbeddableInRealLine (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_embeddableInRealLine
theorem fact445 : ¬(TopologyByExample.HasCountableDispersionSet (ℕ → ℝ)) := TopologyByExample.PolishSpaces.realPower_not_hasCountableDispersionSet
theorem fact446 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℝ) := TopologyByExample.PolishSpaces.realPower_nowhereLocallyCompact
theorem fact447 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → ℝ)) :=
  propLogic37 _ _ fact446 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ → ℝ)))
theorem fact448 : TopologyByExample.HomogeneousSpace (ℕ → ℝ) :=
  propLogic3 _ _ fact410 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℝ)))
theorem fact449 : ¬(LocallyCompactSpace (ℕ → ℝ)) :=
  propLogic60 _ _ _ fact392 («conditional_rule.countable-power-locally-compact» (X := (ℝ)))
theorem fact450 : LocallyConnectedSpace (ℕ → ℝ) :=
  propLogic61 _ _ _ fact415 fact398 («conditional_rule.countable-power-locally-connected» (X := (ℝ)))
theorem fact451 : ¬(TopologyByExample.PunctiformSpace (ℕ → ℝ)) :=
  propLogic42 _ _ fact417 («conditional_rule.countable-power-punctiform-reflection» (X := (ℝ)))
theorem fact452 : ¬(TopologyByExample.RigidSpace (ℕ → ℝ)) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact453 : ¬(TopologyByExample.ScatteredSpace (ℕ → ℝ)) :=
  propLogic26 _ _ fact406 («conditional_rule.countable-power-scattered» (X := (ℝ)))
theorem fact454 : SecondCountableTopology (ℕ → ℝ) :=
  propLogic59 _ _ fact421 («conditional_rule.countable-power-second-countable» (X := (ℝ)))
theorem fact455 : TopologicalSpace.SeparableSpace (ℕ → ℝ) :=
  propLogic59 _ _ fact422 («conditional_rule.countable-power-separable» (X := (ℝ)))
theorem fact456 : ¬(SigmaCompactSpace (ℕ → ℝ)) :=
  propLogic62 _ _ fact392 («conditional_rule.countable-power-sigma-compact» (X := (ℝ)))
theorem fact457 : ¬(Subsingleton (ℕ → ℝ)) :=
  propLogic7 _ _ fact436 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (ℕ → ℝ)))
theorem fact458 : ¬(TotallyDisconnectedSpace (ℕ → ℝ)) :=
  propLogic58 _ _ fact428 («conditional_rule.countable-power-totally-disconnected» (X := (ℝ)))
theorem fact459 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℕ → ℝ)) :=
  propLogic58 _ _ fact429 («conditional_rule.countable-power-totally-path-disconnected» (X := (ℝ)))
theorem fact460 : ¬(TotallySeparatedSpace (ℕ → ℝ)) :=
  propLogic58 _ _ fact430 («conditional_rule.countable-power-totally-separated» (X := (ℝ)))
theorem fact461 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → ℝ)) := TopologyByExample.PolishSpaces.not_weaklyInfiniteDimensionalSpace_realPower
theorem fact462 : ¬(ZeroDimensionalSpace (ℕ → ℝ)) :=
  propLogic58 _ _ fact432 («conditional_rule.countable-power-zero-dimensional» (X := (ℝ)))
theorem fact463 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic48 _ _ _ fact43 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact464 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact201 fact44 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact465 : ¬(PreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h797 : Nonempty (ℕ → Bool) := condition219
  have _h798 : Nonempty ℕ := condition74
  propLogic64 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact466 : ¬(TopologyByExample.PathPreconnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  have _h802 : Nonempty (ℕ → Bool) := condition219
  have _h803 : Nonempty ℕ := condition74
  propLogic64 _ («conditional_rule.sum-not-path-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact467 : ¬(ContractibleSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic6 _ _ fact466 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact468 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
theorem fact469 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  propLogic13 _ _ _ fact201 fact468 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → Bool)))
theorem fact470 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic33 _ _ _ fact469 fact55 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact471 : TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact223 fact56 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact472 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact473 : TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact472 fact57 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact474 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic38 _ _ _ fact237 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact475 : TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact222 fact51 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact476 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic0 _ _ fact472 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact477 : TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact476 fact59 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact478 : ¬(TopologyByExample.FixedPointProperty ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic7 _ _ fact465 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := ((ℕ → Bool) ⊕ (ℕ))))
theorem fact479 : TopologyByExample.HasCountableDispersionSet (ℕ → Bool) :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (ℕ → Bool)))
theorem fact480 : TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact479 fact62 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact481 : TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic65 _ _ _ fact64 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact482 : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact234 fact76 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact483 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact270 fact83 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact484 : T1Space ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact246 fact87 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact485 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h839 : (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) → (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) → (T1Space ((ℕ → Bool) ⊕ (ℕ))) → (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (ℕ → Bool) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ)) := h2
      let : T1Space ((ℕ → Bool) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder)
    have h832 : ∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder := propLogic66 (∃ o : LinearOrder ((ℕ → Bool) ⊕ (ℕ)), @OrderTopology ((ℕ → Bool) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ))) (T1Space ((ℕ → Bool) ⊕ (ℕ))) (ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ))) fact482 fact483 fact484 h839
    exact h832
theorem fact486 : LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact261 fact52 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact487 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic38 _ _ _ fact265 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact488 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ))) :=
  propLogic38 _ _ _ fact335 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact489 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact212 fact84 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact490 : SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact282 fact86 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact491 : TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact209 fact79 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact492 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact493 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h855 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h854 : CompletelyNormalSpace (ℕ → Bool) := propLogic3 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact492 h855
    exact h854
theorem fact494 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic57 _ _ _ _ fact270 fact493 fact223 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact495 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ)) :=
  propLogic63 _ _ _ fact494 fact89 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ)))
theorem fact496 : ¬(CompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact435 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact497 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic68 _ _ _ fact201 fact437 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact498 : TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic1 _ _ _ fact469 fact439 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact499 : ¬(TopologyByExample.CountableDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact440 («conditional_rule.sum-countable-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact500 : ¬(TopologyByExample.DimAtMostOneSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact442 («conditional_rule.sum-dim-at-most-one» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact501 : ¬(DiscreteTopology ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ fact237 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact502 : ¬(TopologyByExample.EmbeddableInRealLine ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact444 («conditional_rule.sum-embeddable-in-real-line» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact503 : ¬(TopologyByExample.FiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact441 («conditional_rule.sum-finite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact504 : ¬(TopologyByExample.HasCountableDispersionSet ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact445 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact505 : ¬(LocallyCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact449 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact506 : ¬(LocallyConnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ fact265 («conditional_rule.sum-locally-connected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact507 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact451 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact508 : ¬(TopologyByExample.ScatteredSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic69 _ _ _ fact277 («conditional_rule.sum-scattered» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact509 : SecondCountableTopology ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic68 _ _ _ fact270 fact454 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact510 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (ℕ → ℝ)) :=
  propLogic68 _ _ _ fact212 fact455 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact511 : ¬(SigmaCompactSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact456 («conditional_rule.sum-sigma-compact» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact512 : ¬(TotallyDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact458 («conditional_rule.sum-totally-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact513 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact459 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact514 : ¬(TotallySeparatedSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact460 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact515 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact461 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact516 : ¬(ZeroDimensionalSpace ((ℕ → Bool) ⊕ (ℕ → ℝ))) :=
  propLogic67 _ _ _ fact462 («conditional_rule.sum-zero-dimensional» (X := (ℕ → Bool)) (Y := (ℕ → ℝ)))
theorem fact517 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact518 : TopologicalSpace.IsCompletelyMetrizableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact517 fact200 («conditional_rule.sum-completely-metrizable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact519 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact520 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact519 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact521 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact522 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact523 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact520 fact211 fact521 fact199 fact522 («conditional_rule.sum-crowded-discrete-symmetry» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact524 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact525 : TopologyByExample.CountableDimensionalSpace Bool :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Bool)))
theorem fact526 : TopologyByExample.CountableDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact524 fact525 («conditional_rule.sum-countable-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact527 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact528 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ fact527 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact529 : ¬(TopologyByExample.DimAtMostOneSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic38 _ _ _ fact528 («conditional_rule.sum-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact530 : ¬(TopologyByExample.FiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic38 _ _ _ fact527 («conditional_rule.sum-finite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact531 : TopologyByExample.ScatteredSpace Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact532 : TopologyByExample.HasIsolatedPoint Bool :=
  propLogic22 _ _ _ fact531 fact247 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (Bool)) (h2 := h2))
theorem fact533 : TopologyByExample.HasIsolatedPoint ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic65 _ _ _ fact532 («conditional_rule.sum-has-isolated-point-clauses» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact534 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact535 : LocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact534 fact260 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact536 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact537 : LocallyConnectedSpace Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (Bool)))
theorem fact538 : LocallyConnectedSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact536 fact537 («conditional_rule.sum-locally-connected» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact539 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact534 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition540 : Nonempty TopologyByExample.DisjointCubes := by
  have h932 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h932
theorem fact541 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  have _h933 : Nonempty TopologyByExample.DisjointCubes := condition540
  propLogic14 _ _ fact539 (fun _ ↦ «conditional_rule.nonempty-weakly-locally-compact-implies-not-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact542 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool))) :=
  propLogic38 _ _ _ fact541 («conditional_rule.sum-nowhere-locally-compact» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact543 : SecondCountableTopology ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact519 fact210 («conditional_rule.sum-second-countable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact544 : TopologicalSpace.SeparableSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact520 fact211 («conditional_rule.sum-separable» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
theorem fact545 : TopologyByExample.CWComplexSpace TopologyByExample.DisjointCubes := TopologyByExample.CWComplexes.disjointCubes_cw
theorem fact546 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic0 _ _ fact545 (fun _ ↦ «conditional_rule.cw-complex-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact547 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic3 _ _ fact546 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact548 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic57 _ _ _ _ fact519 fact547 fact524 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact549 : TopologyByExample.FullyT4Space Bool :=
  propLogic0 _ _ fact199 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (Bool)))
theorem fact550 : NormalSpace Bool :=
  propLogic0 _ _ fact549 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (Bool)))
theorem fact551 : TopologyByExample.DimAtMostOneSpace Bool :=
  propLogic3 _ _ fact206 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Bool)))
theorem fact552 : TopologyByExample.FiniteDimensionalSpace Bool :=
  propLogic0 _ _ fact551 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Bool)))
theorem fact553 : TopologyByExample.WeaklyInfiniteDimensionalSpace Bool :=
  propLogic17 _ _ _ fact550 fact552 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Bool)))
theorem fact554 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((TopologyByExample.DisjointCubes) ⊕ (Bool)) :=
  propLogic63 _ _ _ fact548 fact553 («conditional_rule.sum-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)) (Y := (Bool)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
