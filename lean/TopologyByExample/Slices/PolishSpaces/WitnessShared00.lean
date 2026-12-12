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
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DisjointCubes
public import TopologyByExample.Spaces.FiniteRealIntervalSums
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RationalTangentDisc
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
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
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
public import TopologyByExample.Theorems.EuclideanEmbedding
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
public import TopologyByExample.Theorems.HomeomorphismGroupExamples
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
public import TopologyByExample.Theorems.IsolatedComposition
import TopologyByExample.Theorems.KappaDowker.Basic
import TopologyByExample.Theorems.KappaDowker.Cardinals
import TopologyByExample.Theorems.KappaDowker.Normal
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MiscMoreEmbedding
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
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCDHAndTail
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesClassic3
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesGlue
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
theorem fact0 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact1 : ¬(Finite ℕ) :=
  have h4 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h4
  (by
    let X := ℕ
    let h_infinite := h4
    exact (Infinite.not_finite))
theorem fact2 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact4 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact5 : ¬(CompactSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact1 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact6 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact7 : CompletelyRegularSpace ℕ :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℕ)))
theorem fact8 : ¬(Subsingleton ℕ) :=
  propLogic3 _ _ fact1 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact9 : ¬(PreconnectedSpace ℕ) :=
  propLogic0 _ _ _ fact0 fact8 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact10 : ¬(TopologyByExample.PathPreconnectedSpace ℕ) :=
  propLogic3 _ _ fact9 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℕ)))
theorem fact11 : ¬(ContractibleSpace ℕ) :=
  propLogic4 _ _ fact10 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (ℕ)))
theorem fact12 : LocallyConnectedSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact13 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact14 : LocallyCompactSpace ℕ :=
  propLogic5 _ _ _ fact12 fact13 (fun _ _ ↦ «conditional_rule.locally-connected-embeddable-in-real-line-implies-locally-compact» (X := (ℕ)))
theorem fact15 : TopologyByExample.CoreCompactSpace ℕ :=
  propLogic2 _ _ fact14 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (ℕ)))
theorem fact16 : Countable ℕ :=
  have h29 : Countable ℕ := inferInstance
  let : Countable ℕ := h29
  (by
    let X := ℕ
    let h_countable := h29
    exact (inferInstance))
theorem fact17 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic2 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact18 : TopologyByExample.CountableDimensionalSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dimensional» (X := (ℕ)))
theorem fact19 : TopologyByExample.DimAtMostOneSpace ℕ :=
  propLogic2 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ)))
theorem fact20 : TopologyByExample.FiniteDimensionalSpace ℕ :=
  propLogic1 _ _ fact19 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ)))
theorem fact21 : ¬(TopologyByExample.FixedPointProperty ℕ) :=
  propLogic6 _ _ _ fact13 fact5 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (ℕ)))
theorem fact22 : TopologyByExample.FullyT4Space ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-fully-t4» (X := (ℕ)))
theorem fact23 : TopologyByExample.HasCountableDispersionSet ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (ℕ)))
theorem fact24 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact25 : TopologyByExample.HasIsolatedPoint ℕ :=
  propLogic7 _ _ _ fact24 fact3 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-implies-not-group» (X := (ℕ)) (h2 := h2))
theorem fact26 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic8 _ _ _ fact0 fact8 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact27 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact28 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact29 : T2Space ℕ :=
  propLogic1 _ _ fact28 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact30 : TopologyByExample.KCSpace ℕ :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (ℕ)))
theorem fact31 : LindelofSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-lindelof» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact32 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h61 : (DiscreteTopology ℕ) → (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) := by
      clear * -
      let X : Type _ := ℕ
      intro h1
      let : DiscreteTopology ℕ := h1
      exact («conditional_rule.discrete-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder)
    have h60 : ∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder := propLogic1 (DiscreteTopology ℕ) (∃ o : LinearOrder ℕ, @OrderTopology ℕ _ o.toPreorder) fact0 h61
    exact h60
theorem fact33 : NormalSpace ℕ :=
  propLogic1 _ _ fact22 (fun _ ↦ «conditional_rule.fully-t4-implies-normal» (X := (ℕ)))
theorem fact34 : ¬(TopologyByExample.NowhereLocallyCompactSpace ℕ) :=
  propLogic9 _ _ fact25 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (ℕ)))
theorem fact35 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact36 : T0Space ℕ :=
  propLogic1 _ _ fact24 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact37 : TotallySeparatedSpace ℕ :=
  propLogic5 _ _ _ fact35 fact36 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact38 : TotallyDisconnectedSpace ℕ :=
  propLogic2 _ _ fact37 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact39 : TopologyByExample.PunctiformSpace ℕ :=
  propLogic2 _ _ fact38 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℕ)))
theorem fact40 : RegularSpace ℕ :=
  propLogic1 _ _ fact7 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℕ)))
theorem fact41 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact42 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact43 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact44 : SigmaCompactSpace ℕ :=
  propLogic1 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ)))
theorem fact45 : T1Space ℕ :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact46 : TopologyByExample.TotallyPathDisconnectedSpace ℕ :=
  propLogic10 _ _ _ fact16 fact45 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (ℕ)))
theorem fact47 : TopologyByExample.WeaklyInfiniteDimensionalSpace ℕ :=
  propLogic11 _ _ _ fact33 fact20 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact48 : WeaklyLocallyCompactSpace ℕ :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact49 : ¬(LocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_locallyCompact
theorem fact50 : ¬(AlexandrovDiscrete TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact49 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact51 : ¬(SigmaCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.DiscreteRationalExtension.not_sigmaCompactSpace
theorem fact52 : ¬(CompactSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic4 _ _ fact51 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact53 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DiscreteRationalExtension) := TopologyByExample.HomeoGroups.discreteRationalExtension_not_compactOpenHomeoGroup
theorem fact54 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.isCompletelyMetrizableSpace
theorem fact55 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_countableDenseHomogeneous
theorem fact56 : ZeroDimensionalSpace TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.zeroDimensionalSpace
theorem fact57 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact56 (fun _ ↦ «conditional_rule.zero-dimensional-implies-countable-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact58 : SecondCountableTopology TopologyByExample.DiscreteRationalExtension := TopologyByExample.DiscreteRationalExtension.secondCountableTopology
theorem fact59 : LindelofSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact60 : TopologyByExample.DimAtMostOneSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic12 _ _ _ fact59 fact56 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact61 : ¬(DiscreteTopology TopologyByExample.DiscreteRationalExtension) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact62 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact60 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact63 : TopologyByExample.HasIsolatedPoint TopologyByExample.DiscreteRationalExtension := TopologyByExample.PolishSpaces.discreteRationalExtension_hasIsolatedPoint
theorem fact64 : ¬(LocallyConnectedSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic13 _ _ _ fact56 fact50 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact65 : TopologicalSpace.MetrizableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact66 : ParacompactSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact67 : T2Space TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact68 : NormalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic12 _ _ _ fact66 fact67 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact69 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_nowhereLocallyCompact
theorem fact70 : ¬(TopologyByExample.RigidSpace TopologyByExample.DiscreteRationalExtension) := TopologyByExample.PolishSpaces.discreteRationalExtension_not_rigid
theorem fact71 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DiscreteRationalExtension) :=
  propLogic0 _ _ _ fact58 fact51 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact72 : TopologicalSpace.SeparableSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic1 _ _ fact58 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact73 : T1Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact67 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact74 : T0Space TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact75 : TotallySeparatedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic5 _ _ _ fact56 fact74 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact76 : TotallyDisconnectedSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact77 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DiscreteRationalExtension :=
  propLogic11 _ _ _ fact68 fact62 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DiscreteRationalExtension)))
theorem fact78 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.isCompletelyMetrizableSpace
theorem fact79 : BaireSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact78 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.DisjointCubes)))
theorem fact80 : ¬(CompactSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_compactSpace
theorem fact81 : TopologicalSpace.MetrizableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact78 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.DisjointCubes)))
theorem fact82 : PerfectlyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact83 : CompletelyNormalSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact82 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.DisjointCubes)))
theorem fact84 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_countableDenseHomogeneous
theorem fact85 : TopologyByExample.CountableDimensionalSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.countableDimensionalSpace
theorem fact86 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.DisjointCubes) := TopologyByExample.PolishSpaces.disjointCubes_not_finiteDimensional
theorem fact87 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.DisjointCubes) :=
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact88 : ¬(DiscreteTopology TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact84 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.DisjointCubes)))
theorem fact89 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_embeddableInRealLine
theorem fact90 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasCountableDispersionSet
theorem fact91 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_hasIsolatedPoint
theorem fact92 : SecondCountableTopology TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.secondCountableTopology
theorem fact93 : LindelofSpace TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.DisjointCubes)))
theorem fact94 : LocallyCompactSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyCompactSpace
theorem fact95 : LocallyConnectedSpace TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.locallyConnectedSpace
theorem fact96 : LocallyPathConnectedSpace TopologyByExample.DisjointCubes :=
  propLogic10 _ _ _ fact78 fact95 (fun _ _ ↦ «conditional_rule.completely-metrizable-locally-connected-implies-locally-path-connected» (X := (TopologyByExample.DisjointCubes)))
theorem fact97 : T2Space TopologyByExample.DisjointCubes := TopologyByExample.DisjointCubes.t2Space
theorem fact98 : WeaklyLocallyCompactSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact94 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.DisjointCubes)))
theorem fact99 : SigmaCompactSpace TopologyByExample.DisjointCubes :=
  propLogic14 _ _ _ fact93 fact98 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.DisjointCubes)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition100 : Nonempty TopologyByExample.DisjointCubes := by
  have h154 : Nonempty TopologyByExample.DisjointCubes := inferInstance
  exact h154
theorem fact101 : ¬(Subsingleton TopologyByExample.DisjointCubes) :=
  have _h155 : Nonempty TopologyByExample.DisjointCubes := condition100
  propLogic3 _ _ fact91 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.DisjointCubes)))
theorem fact102 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.DisjointCubes) :=
  propLogic15 _ _ _ _ _ fact97 fact79 fact99 fact101 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-subsingleton» (X := (TopologyByExample.DisjointCubes)))
theorem fact103 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_punctiformSpace
theorem fact104 : ¬(TopologyByExample.RigidSpace TopologyByExample.DisjointCubes) := TopologyByExample.DisjointCubes.not_rigidSpace
theorem fact105 : T1Space TopologyByExample.DisjointCubes :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DisjointCubes)))
theorem fact106 : ¬(TotallyDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact90 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.DisjointCubes)))
theorem fact107 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.DisjointCubes) :=
  propLogic16 _ _ _ fact105 fact106 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact108 : TopologicalSpace.SeparableSpace TopologyByExample.DisjointCubes :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DisjointCubes)))
theorem fact109 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DisjointCubes) :=
  propLogic6 _ _ _ fact96 fact88 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.DisjointCubes)))
theorem fact110 : ¬(TotallySeparatedSpace TopologyByExample.DisjointCubes) :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.DisjointCubes)))
theorem fact111 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.DisjointCubes :=
  propLogic17 _ _ _ _ fact92 fact83 fact85 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.DisjointCubes)))
theorem fact112 : ¬(ZeroDimensionalSpace TopologyByExample.DisjointCubes) :=
  propLogic18 _ _ _ fact93 fact87 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.DisjointCubes)))
theorem fact113 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact114 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact115 : CompactSpace Unit :=
  propLogic19 _ _ _ fact113 fact114 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact116 : Subsingleton Unit := inferInstance
theorem fact117 : DiscreteTopology Unit :=
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact118 : TopologicalSpace.IsCompletelyMetrizableSpace Unit :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Unit)))
theorem fact119 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact120 : TopologyByExample.CountableDimensionalSpace Unit :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (Unit)))
theorem fact121 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact122 : TopologyByExample.DimAtMostOneSpace Unit :=
  propLogic2 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (Unit)))
theorem fact123 : TopologyByExample.FiniteDimensionalSpace Unit :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (Unit)))
theorem fact124 : TopologyByExample.HasCountableDispersionSet Unit :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition125 : Nonempty Unit := by
  have h191 : Nonempty Unit := inferInstance
  exact h191
theorem fact126 : TopologyByExample.HasIsolatedPoint Unit :=
  have _h192 : Nonempty Unit := condition125
  propLogic2 _ _ fact116 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (Unit)))
theorem fact127 : LocallyCompactSpace Unit :=
  propLogic11 _ _ _ fact121 fact115 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (Unit)))
theorem fact128 : LocallyConnectedSpace Unit :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact129 : T2Space Unit :=
  propLogic1 _ _ fact121 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact130 : NormalSpace Unit :=
  propLogic14 _ _ _ fact115 fact129 (fun _ _ ↦ «conditional_rule.compact-t2-implies-normal» (X := (Unit)))
theorem fact131 : ¬(TopologyByExample.NowhereLocallyCompactSpace Unit) :=
  propLogic9 _ _ fact126 (fun _ ↦ «conditional_rule.has-isolated-point-implies-not-nowhere-locally-compact» (X := (Unit)))
theorem fact132 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact133 : TopologyByExample.PunctiformSpace Unit :=
  propLogic20 _ _ _ fact114 fact132 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact134 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact114 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact135 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact136 : SigmaCompactSpace Unit :=
  propLogic1 _ _ fact115 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (Unit)))
theorem fact137 : T1Space Unit :=
  propLogic2 _ _ fact129 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact138 : TotallyDisconnectedSpace Unit :=
  propLogic10 _ _ _ fact115 fact133 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact139 : TopologyByExample.WeaklyInfiniteDimensionalSpace Unit :=
  propLogic11 _ _ _ fact130 fact123 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (Unit)))
theorem fact140 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact141 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact142 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact143 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact144 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact145 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact144 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact146 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact147 : LindelofSpace TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact146 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact148 : LocallyCompactSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyCompactSpace
theorem fact149 : WeaklyLocallyCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact150 : SigmaCompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ _ fact147 fact149 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact151 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact140 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact152 : RegularSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact153 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact154 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic2 _ _ fact153 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact155 : TopologyByExample.HasCountableDispersionSet TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.hasCountableDispersionSet
theorem fact156 : TopologyByExample.DimAtMostOneSpace TopologyByExample.OpenRigidDendrite :=
  propLogic21 _ _ _ _ _ fact150 fact152 fact154 fact155 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-regular-t1-cds-implies-dim-at-most-one» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact157 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact158 : TopologyByExample.CountableDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic22 _ _ _ _ fact157 fact146 fact152 (fun _ _ _ ↦ «conditional_rule.finite-dimensional-second-countable-regular-implies-countable-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact159 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact160 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h244 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h243 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic23 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact146 fact159 h244
  exact h243
theorem fact161 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact160 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact162 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition163 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h248 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h248
theorem fact164 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h249 : Nonempty TopologyByExample.OpenRigidDendrite := condition163
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact165 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic24 _ _ _ _ fact145 fact154 fact164 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact166 : LocallyConnectedSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.locallyConnectedSpace
theorem fact167 : ParacompactSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact151 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact168 : NormalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic12 _ _ _ fact167 fact153 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact169 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic25 _ _ _ _ _ fact153 fact141 fact150 fact143 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-contractible» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact170 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic26 _ _ _ fact144 fact164 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact171 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact172 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact173 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic27 _ _ _ _ fact154 fact172 fact164 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact174 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact175 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic4 _ _ fact170 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact176 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic3 _ _ fact175 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact177 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.OpenRigidDendrite :=
  propLogic11 _ _ _ fact168 fact157 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact178 : ¬(ZeroDimensionalSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic28 _ _ _ _ fact146 fact154 fact159 (fun _ _ _ ↦ «conditional_rule.zero-dimensional-second-countable-t1-implies-embeddable-in-real-line» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact179 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.RationalTangentDisc.not_weaklyLocallyCompactSpace
theorem fact180 : ¬(CompactSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact181 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.isCompletelyMetrizableSpace
theorem fact182 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact183 : PreconnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact182 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact184 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_hasCountableDispersionSet
theorem fact185 : ¬(Countable TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact184 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_countableDenseHomogeneous
theorem fact187 : TopologyByExample.CountableDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_countableDimensional
theorem fact188 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_dimAtMostOne
theorem fact189 : ¬(DiscreteTopology TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact190 : TopologyByExample.EuclideanEmbeddable TopologyByExample.RationalTangentDisc := TopologyByExample.EuclideanEmbeddable.rationalTangent
theorem fact191 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_embeddableInRealLine
theorem fact192 : TopologyByExample.FiniteDimensionalSpace TopologyByExample.RationalTangentDisc := TopologyByExample.PolishSpaces.rationalTangentDisc_finiteDimensional
theorem fact193 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_fixedPointProperty
theorem fact194 : TopologicalSpace.MetrizableSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact181 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact195 : T2Space TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact196 : T1Space TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RationalTangentDisc)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition197 : Nonempty TopologyByExample.RationalTangentDisc := by
  have h290 : Nonempty TopologyByExample.RationalTangentDisc := inferInstance
  exact h290
theorem fact198 : ¬(Subsingleton TopologyByExample.RationalTangentDisc) :=
  have _h291 : Nonempty TopologyByExample.RationalTangentDisc := condition197
  propLogic3 _ _ fact193 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact199 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.RationalTangentDisc) :=
  propLogic24 _ _ _ _ fact183 fact196 fact198 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact200 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_homogeneous
theorem fact201 : SigmaCompactSpace TopologyByExample.RationalTangentDisc := inferInstance
theorem fact202 : LindelofSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact201 (fun _ ↦ «conditional_rule.sigma-compact-implies-lindelof» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact203 : TopologyByExample.LocallyArcConnectedSpace TopologyByExample.RationalTangentDisc := TopologyByExample.RationalTangentDisc.locallyArcConnectedSpace
theorem fact204 : ¬(LocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_locallyCompact
theorem fact205 : LocallyPathConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact206 : LocallyConnectedSpace TopologyByExample.RationalTangentDisc :=
  propLogic2 _ _ fact205 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact207 : ParacompactSpace TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact208 : NormalSpace TopologyByExample.RationalTangentDisc :=
  propLogic12 _ _ _ fact207 fact195 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact209 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_nowhereLocallyCompact
theorem fact210 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.RationalTangentDisc) :=
  propLogic26 _ _ _ fact183 fact200 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact211 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic6 _ _ _ fact205 fact189 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact212 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RationalTangentDisc) :=
  propLogic4 _ _ fact211 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact213 : ¬(TopologyByExample.RigidSpace TopologyByExample.RationalTangentDisc) := TopologyByExample.PolishSpaces.rationalTangentDisc_not_rigid
theorem fact214 : SecondCountableTopology TopologyByExample.RationalTangentDisc :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.embeddable-in-euclidean-space-implies-second-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact215 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RationalTangentDisc) :=
  propLogic23 _ _ _ fact214 fact185 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact216 : TopologicalSpace.SeparableSpace TopologyByExample.RationalTangentDisc :=
  propLogic29 _ _ fact186 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RationalTangentDisc)) (h1 := h1))
theorem fact217 : ¬(TotallyDisconnectedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact218 : ¬(TotallySeparatedSpace TopologyByExample.RationalTangentDisc) :=
  propLogic3 _ _ fact217 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact219 : TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RationalTangentDisc :=
  propLogic11 _ _ _ fact208 fact192 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact220 : ¬(ZeroDimensionalSpace TopologyByExample.RationalTangentDisc) :=
  propLogic18 _ _ _ fact202 fact188 (fun _ _ ↦ «conditional_rule.zero-dimensional-lindelof-implies-dim-at-most-one» (X := (TopologyByExample.RationalTangentDisc)))
theorem fact221 : TopologyByExample.RigidSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.rigidSpace
theorem fact222 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact221 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.RigidRealPower)))
theorem fact223 : ¬(SigmaCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_sigmaCompactSpace
theorem fact224 : ¬(CompactSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.isCompletelyMetrizableSpace
theorem fact226 : TopologicalSpace.MetrizableSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.RigidRealPower)))
theorem fact227 : PerfectlyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact228 : CompletelyNormalSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact227 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact229 : ContractibleSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.contractibleSpace
theorem fact230 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact231 : PreconnectedSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RigidRealPower)))
theorem fact232 : ¬(Countable TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact223 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact233 : TopologicalSpace.SeparableSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.separableSpace
theorem fact234 : ∀ S : Set (Set TopologyByExample.RigidRealPower), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic2 _ _ fact233 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.RigidRealPower)))
theorem fact235 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RigidRealPower) :=
  propLogic30 _ _ _ _ fact233 fact222 fact232 (fun _ _ _ ↦ «conditional_rule.separable-cdh-abelian-implies-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact236 : SecondCountableTopology TopologyByExample.RigidRealPower :=
  propLogic14 _ _ _ fact226 fact233 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.RigidRealPower)))
theorem fact237 : ¬(TopologyByExample.WeaklyInfiniteDimensionalSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_weaklyInfiniteDimensionalSpace
theorem fact238 : ¬(TopologyByExample.CountableDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic31 _ _ _ _ fact236 fact228 fact237 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact239 : ParacompactSpace TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-paracompact» (X := (TopologyByExample.RigidRealPower)))
theorem fact240 : T2Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RigidRealPower)))
theorem fact241 : NormalSpace TopologyByExample.RigidRealPower :=
  propLogic12 _ _ _ fact239 fact240 (fun _ _ ↦ «conditional_rule.paracompact-t2-implies-normal» (X := (TopologyByExample.RigidRealPower)))
theorem fact242 : ¬(TopologyByExample.FiniteDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact241 fact237 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact243 : ¬(TopologyByExample.DimAtMostOneSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact242 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (TopologyByExample.RigidRealPower)))
theorem fact244 : ¬(DiscreteTopology TopologyByExample.RigidRealPower) :=
  propLogic18 _ _ _ fact234 fact232 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.RigidRealPower)) (h1 := h1))
theorem fact245 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_hasCountableDispersionSet
theorem fact246 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact247 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_fixedPointProperty
theorem fact248 : LindelofSpace TopologyByExample.RigidRealPower :=
  propLogic2 _ _ fact236 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (TopologyByExample.RigidRealPower)))
theorem fact249 : ¬(LocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic32 _ _ _ _ fact231 fact226 fact223 (fun _ _ _ ↦ «conditional_rule.connected-locally-compact-metrizable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact250 : LocallyConnectedSpace TopologyByExample.RigidRealPower := TopologyByExample.RigidRealPower.locallyConnectedSpace
theorem fact251 : ¬(TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.RigidRealPower) := TopologyByExample.RigidRealPower.not_nowhereLocallyCompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition252 : Nonempty TopologyByExample.RigidRealPower := by
  have h369 : Nonempty TopologyByExample.RigidRealPower := @Nontrivial.to_nonempty _ TopologyByExample.RigidRealPower.nontrivial
  exact h369
theorem fact253 : ¬(Subsingleton TopologyByExample.RigidRealPower) :=
  have _h370 : Nonempty TopologyByExample.RigidRealPower := condition252
  propLogic3 _ _ fact247 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.RigidRealPower)))
theorem fact254 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic26 _ _ _ fact230 fact253 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.RigidRealPower)))
theorem fact255 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.RigidRealPower) :=
  propLogic4 _ _ fact254 (fun _ ↦ «conditional_rule.punctiform-implies-totally-path-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact256 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.RigidRealPower) :=
  propLogic0 _ _ _ fact236 fact223 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact257 : T0Space TopologyByExample.RigidRealPower :=
  propLogic1 _ _ fact221 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.RigidRealPower)))
theorem fact258 : ¬(TotallyDisconnectedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact245 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RigidRealPower)))
theorem fact259 : ¬(TotallySeparatedSpace TopologyByExample.RigidRealPower) :=
  propLogic3 _ _ fact258 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RigidRealPower)))
theorem fact260 : ¬(WeaklyLocallyCompactSpace TopologyByExample.RigidRealPower) :=
  propLogic33 _ _ _ fact248 fact223 (fun _ _ ↦ «conditional_rule.lindelof-weakly-locally-compact-implies-sigma-compact» (X := (TopologyByExample.RigidRealPower)))
theorem fact261 : ¬(ZeroDimensionalSpace TopologyByExample.RigidRealPower) :=
  propLogic26 _ _ _ fact257 fact259 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.RigidRealPower)))
theorem fact262 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact263 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact264 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic34 _ _ fact263 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
theorem fact265 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact266 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact267 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact268 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic12 _ _ _ fact265 fact267 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact269 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ fact264 fact268 («conditional_rule.sum-completely-metrizable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact270 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact271 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact270 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact272 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact271 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact273 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic1 _ _ fact272 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
theorem fact274 : ¬(Subsingleton Bool) :=
  have h407 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h407
  (by
    let X := Bool
    let h_nontrivial := h407
    exact (not_subsingleton X))
theorem fact275 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic36 _ _ fact274 («conditional_rule.countable-power-discrete» (X := (Bool)))
theorem fact276 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic23 _ _ _ fact273 fact275 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
theorem fact277 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact278 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact279 : ¬(DiscreteTopology TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact280 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic23 _ _ _ fact277 fact279 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact281 : ¬(TopologyByExample.HasIsolatedPoint ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic37 _ _ _ fact276 fact280 («conditional_rule.sum-has-isolated-point-clauses» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact282 : Finite Bool :=
  have h420 : Finite Bool := inferInstance
  let : Finite Bool := h420
  (by
    let X := Bool
    let h_finite := h420
    exact (inferInstance))
theorem fact283 : AlexandrovDiscrete Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact284 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact283 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact285 : CompactSpace Bool :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact286 : LocallyCompactSpace (ℕ → Bool) :=
  propLogic38 _ _ _ fact284 fact285 («conditional_rule.countable-power-locally-compact» (X := (Bool)))
theorem fact287 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact265 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact288 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic12 _ _ _ fact287 fact267 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact289 : LocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ fact286 fact288 («conditional_rule.sum-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact290 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact291 : T2Space Bool :=
  propLogic1 _ _ fact290 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact292 : T2Space (ℕ → Bool) :=
  propLogic34 _ _ fact291 («conditional_rule.countable-power-t2» (X := (Bool)))
theorem fact293 : BaireSpace (ℕ → Bool) :=
  propLogic2 _ _ fact264 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (ℕ → Bool)))
theorem fact294 : SigmaCompactSpace (ℕ → Bool) :=
  propLogic39 _ _ fact285 («conditional_rule.countable-power-sigma-compact» (X := (Bool)))
theorem fact295 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
theorem fact296 : ¬(TopologyByExample.NowhereLocallyCompactSpace (ℕ → Bool)) :=
  propLogic40 _ _ _ _ _ fact292 fact293 fact294 fact295 (fun _ _ _ _ ↦ «conditional_rule.sigma-compact-t2-baire-nowhere-locally-compact-implies-not-groupable» (X := (ℕ → Bool)))
theorem fact297 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic41 _ _ _ fact296 («conditional_rule.sum-nowhere-locally-compact» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact298 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact299 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic3 _ _ fact298 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact300 : ¬(TopologyByExample.PunctiformSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic8 _ _ _ fact266 fact299 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact301 : ¬(TopologyByExample.PunctiformSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space))) :=
  propLogic42 _ _ _ fact300 («conditional_rule.sum-punctiform» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact302 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact303 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact302 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact304 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact303 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact305 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic34 _ _ fact304 («conditional_rule.countable-power-separable» (X := (Bool)))
theorem fact306 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact307 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact306 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact308 : TopologicalSpace.SeparableSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ fact305 fact307 («conditional_rule.sum-separable» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact309 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic2 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact310 : TotallyDisconnectedSpace Bool :=
  propLogic43 _ _ _ _ fact285 fact302 fact309 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact311 : TopologyByExample.TotallyPathDisconnectedSpace Bool :=
  propLogic1 _ _ fact310 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (Bool)))
theorem fact312 : TopologyByExample.TotallyPathDisconnectedSpace (ℕ → Bool) :=
  propLogic34 _ _ fact311 («conditional_rule.countable-power-totally-path-disconnected» (X := (Bool)))
theorem fact313 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact314 : TopologyByExample.TotallyPathDisconnectedSpace ((ℕ → Bool) ⊕ (TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ _ fact312 fact313 («conditional_rule.sum-totally-path-disconnected» (X := (ℕ → Bool)) (Y := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact315 : ¬(CompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic44 _ _ _ fact5 («conditional_rule.sum-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact316 : RegularSpace (OnePoint (ℕ)) :=
  propLogic45 _ _ _ _ fact29 fact48 («conditional_rule.one-point-compactification-regular-iff» (X := (ℕ)))
theorem fact317 : T2Space (OnePoint (ℕ)) :=
  propLogic46 _ _ _ fact29 fact48 («conditional_rule.one-point-compactification-t2» (X := (ℕ)))
theorem fact318 : TopologyByExample.EmbeddableInRealLine (OnePoint (ℕ)) :=
  propLogic47 _ _ _ _ _ _ _ _ fact0 fact16 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact319 : SecondCountableTopology (OnePoint (ℕ)) :=
  propLogic1 _ _ fact318 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (OnePoint (ℕ))))
theorem fact320 : TopologicalSpace.MetrizableSpace (OnePoint (ℕ)) :=
  propLogic22 _ _ _ _ fact316 fact317 fact319 (fun _ _ _ ↦ «conditional_rule.regular-t2-second-countable-implies-metrizable» (X := (OnePoint (ℕ))))
theorem fact321 : CompactSpace (OnePoint (ℕ)) :=
  propLogic48 _ («conditional_rule.one-point-compactification-compact» (X := (ℕ)))
theorem fact322 : WeaklyLocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (OnePoint (ℕ))))
theorem fact323 : TopologicalSpace.IsCompletelyMetrizableSpace (OnePoint (ℕ)) :=
  propLogic12 _ _ _ fact320 fact322 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (OnePoint (ℕ))))
theorem fact324 : TopologicalSpace.IsCompletelyMetrizableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact323 fact6 («conditional_rule.sum-completely-metrizable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact325 : TopologyByExample.CountableDimensionalSpace (OnePoint (ℕ)) :=
  propLogic50 _ _ fact18 («conditional_rule.one-point-compactification-countable-dimensional» (X := (ℕ)))
theorem fact326 : TopologyByExample.CountableDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact325 fact18 («conditional_rule.sum-countable-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact327 : TopologyByExample.DimAtMostOneSpace (OnePoint (ℕ)) :=
  propLogic51 _ _ _ _ fact29 fact48 fact19 («conditional_rule.one-point-compactification-dim-at-most-one» (X := (ℕ)))
theorem fact328 : TopologyByExample.DimAtMostOneSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact327 fact19 («conditional_rule.sum-dim-at-most-one» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact329 : ¬(DiscreteTopology (OnePoint (ℕ))) :=
  propLogic52 _ _ fact5 («conditional_rule.one-point-compactification-not-discrete» (X := (ℕ)))
theorem fact330 : ¬(DiscreteTopology ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact329 («conditional_rule.sum-discrete» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact331 : TopologyByExample.EmbeddableInRealLine ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact318 fact13 («conditional_rule.sum-embeddable-in-real-line» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact332 : TopologyByExample.FiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact20 (fun _ ↦ «conditional_rule.one-point-compactification-finite-dimensional» (X := (ℕ)))
theorem fact333 : TopologyByExample.FiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact332 fact20 («conditional_rule.sum-finite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact334 : TopologyByExample.HasCountableDispersionSet (OnePoint (ℕ)) :=
  propLogic54 _ _ _ _ _ _ _ _ fact23 («conditional_rule.one-point-compactification-polish-clauses» (X := (ℕ)))
theorem fact335 : TopologyByExample.HasCountableDispersionSet ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact334 fact23 («conditional_rule.sum-has-countable-dispersion-set» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact336 : TopologyByExample.HasIsolatedPoint ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic55 _ _ _ fact25 («conditional_rule.sum-has-isolated-point-clauses» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact337 : ZeroDimensionalSpace (OnePoint (ℕ)) :=
  propLogic56 _ _ _ fact35 fact48 («conditional_rule.one-point-compactification-zero-dimensional-weakly-locally-compact» (X := (ℕ)))
theorem fact338 : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact337 fact35 («conditional_rule.sum-zero-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact339 : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact319 fact42 («conditional_rule.sum-second-countable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact340 : T1Space (OnePoint (ℕ)) :=
  propLogic57 _ _ fact45 («conditional_rule.one-point-compactification-t1» (X := (ℕ)))
theorem fact341 : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact340 fact45 («conditional_rule.sum-t1» (X := (OnePoint (ℕ))) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact342 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h526 : (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) → (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) → (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) → (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) := by
      clear * -
      let X : Type _ := (OnePoint (ℕ)) ⊕ (ℕ)
      intro h1 h2 h3
      let : ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) := h1
      let : SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ)) := h2
      let : T1Space ((OnePoint (ℕ)) ⊕ (ℕ)) := h3
      exact («conditional_rule.zero-dimensional-second-countable-t1-implies-linearly-orderable» (X := X) : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder)
    have h515 : ∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder := propLogic58 (∃ o : LinearOrder ((OnePoint (ℕ)) ⊕ (ℕ)), @OrderTopology ((OnePoint (ℕ)) ⊕ (ℕ)) _ o.toPreorder) (SecondCountableTopology ((OnePoint (ℕ)) ⊕ (ℕ))) (T1Space ((OnePoint (ℕ)) ⊕ (ℕ))) (ZeroDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ))) fact338 fact339 fact341 h526
    exact h515
theorem fact343 : TopologyByExample.SoberSpace (OnePoint (ℕ)) :=
  propLogic59 _ _ _ _ _ _ _ _ _ _ fact29 («conditional_rule.one-point-compactification-domain-transfers» (X := (ℕ)))
theorem fact344 : TopologyByExample.CoreCompactSpace (OnePoint (ℕ)) :=
  propLogic60 _ _ _ _ fact30 fact15 («conditional_rule.one-point-compactification-core-compact» (X := (ℕ)))
theorem fact345 : LocallyCompactSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ fact343 fact344 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (OnePoint (ℕ))))
theorem fact346 : LocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact345 fact14 («conditional_rule.sum-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact347 : TopologyByExample.ScatteredSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ fact24 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
theorem fact348 : TotallyDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic10 _ _ _ fact347 fact340 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint (ℕ))))
theorem fact349 : ¬(LocallyConnectedSpace (OnePoint (ℕ))) :=
  propLogic13 _ _ _ fact348 fact329 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint (ℕ))))
theorem fact350 : ¬(LocallyConnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic53 _ _ _ fact349 («conditional_rule.sum-locally-connected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact351 : ¬(TopologyByExample.NowhereLocallyCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ))) :=
  propLogic44 _ _ _ fact34 («conditional_rule.sum-nowhere-locally-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact352 : TopologyByExample.PunctiformSpace (OnePoint (ℕ)) :=
  propLogic2 _ _ fact348 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (OnePoint (ℕ))))
theorem fact353 : TopologyByExample.PunctiformSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact352 fact39 («conditional_rule.sum-punctiform» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact354 : TopologyByExample.ScatteredSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact347 fact24 («conditional_rule.sum-scattered» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact355 : TopologicalSpace.SeparableSpace (OnePoint (ℕ)) :=
  propLogic57 _ _ fact43 («conditional_rule.one-point-compactification-separable» (X := (ℕ)))
theorem fact356 : TopologicalSpace.SeparableSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact355 fact43 («conditional_rule.sum-separable» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact357 : SigmaCompactSpace (OnePoint (ℕ)) :=
  propLogic1 _ _ fact321 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (OnePoint (ℕ))))
theorem fact358 : SigmaCompactSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact357 fact44 («conditional_rule.sum-sigma-compact» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact359 : TotallyDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact348 fact38 («conditional_rule.sum-totally-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact360 : Countable (OnePoint (ℕ)) :=
  propLogic57 _ _ fact16 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
theorem fact361 : TopologyByExample.TotallyPathDisconnectedSpace (OnePoint (ℕ)) :=
  propLogic10 _ _ _ fact360 fact340 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (OnePoint (ℕ))))
theorem fact362 : TopologyByExample.TotallyPathDisconnectedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact361 fact46 («conditional_rule.sum-totally-path-disconnected» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact363 : T0Space (OnePoint (ℕ)) :=
  propLogic57 _ _ fact36 («conditional_rule.one-point-compactification-t0» (X := (ℕ)))
theorem fact364 : TotallySeparatedSpace (OnePoint (ℕ)) :=
  propLogic5 _ _ _ fact337 fact363 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (OnePoint (ℕ))))
theorem fact365 : TotallySeparatedSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact364 fact37 («conditional_rule.sum-totally-separated» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact366 : TopologyByExample.WeaklyInfiniteDimensionalSpace (OnePoint (ℕ)) :=
  propLogic61 _ _ _ _ fact29 fact48 fact47 («conditional_rule.one-point-compactification-weakly-infinite-dimensional» (X := (ℕ)))
theorem fact367 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((OnePoint (ℕ)) ⊕ (ℕ)) :=
  propLogic49 _ _ _ fact366 fact47 («conditional_rule.sum-weakly-infinite-dimensional» (X := (OnePoint (ℕ))) (Y := (ℕ)))
theorem fact368 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition369 : Nonempty ℝ := by
  have h579 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h579
theorem fact370 : ¬(CompactSpace (ℝ × ℝ)) :=
  have _h580 : Nonempty ℝ := condition369
  have _h581 : Nonempty ℝ := condition369
  propLogic62 _ _ fact368 («conditional_rule.product-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact371 : ¬(CompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact370 («conditional_rule.sum-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact372 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact373 : TopologicalSpace.IsCompletelyMetrizableSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact372 fact372 (fun _ _ ↦ «conditional_rule.product-completely-metrizable.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact374 : TopologicalSpace.IsCompletelyMetrizableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact373 fact264 («conditional_rule.sum-completely-metrizable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact375 : TopologyByExample.CountableDenseHomogeneousSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_countableDenseHomogeneous
theorem fact376 : CompactSpace (ℕ → Bool) :=
  propLogic34 _ _ fact285 («conditional_rule.countable-power-compact» (X := (Bool)))
theorem fact377 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact262 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact378 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic34 _ _ fact377 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
theorem fact379 : SecondCountableTopology (ℕ → Bool) :=
  propLogic34 _ _ fact303 («conditional_rule.countable-power-second-countable» (X := (Bool)))
theorem fact380 : TopologyByExample.HasCofiniteTopology Bool :=
  propLogic10 _ _ _ fact262 fact282 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (Bool)))
theorem fact381 : T1Space Bool :=
  propLogic1 _ _ fact380 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (Bool)))
theorem fact382 : T1Space (ℕ → Bool) :=
  propLogic34 _ _ fact381 («conditional_rule.countable-power-t1» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition383 : Nonempty (ℕ → Bool) := by
  have h604 : Nonempty (ℕ → Bool) := inferInstance
  exact h604
theorem fact384 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h605 : Nonempty (ℕ → Bool) := condition383
  propLogic64 _ _ _ _ _ _ fact376 fact378 fact379 fact382 fact276 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
theorem fact385 : TopologyByExample.CountableDenseHomogeneousSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic19 _ _ _ fact375 fact384 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact386 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact387 : TopologyByExample.CountableDimensionalSpace ℝ :=
  propLogic2 _ _ fact386 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℝ)))
theorem fact388 : TopologyByExample.CountableDimensionalSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact387 fact387 (fun _ _ ↦ «conditional_rule.product-countable-dimensional-preserves» (X := (ℝ)) (Y := (ℝ)))
theorem fact389 : TopologyByExample.EmbeddableInRealLine (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_embeddableInRealLine
theorem fact390 : TopologyByExample.CountableDimensionalSpace (ℕ → Bool) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (ℕ → Bool)))
theorem fact391 : TopologyByExample.CountableDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact388 fact390 («conditional_rule.sum-countable-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact392 : ¬(TopologyByExample.DimAtMostOneSpace (ℝ × ℝ)) := TopologyByExample.PolishSpaces.not_dimAtMostOneSpace_plane
theorem fact393 : ¬(TopologyByExample.DimAtMostOneSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact392 («conditional_rule.sum-dim-at-most-one» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact394 : ¬(DiscreteTopology ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ fact275 («conditional_rule.sum-discrete» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact395 : ¬(TopologyByExample.EmbeddableInRealLine (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_embeddableInRealLine
theorem fact396 : ¬(TopologyByExample.EmbeddableInRealLine ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact395 («conditional_rule.sum-embeddable-in-real-line» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact397 : TopologyByExample.FiniteDimensionalSpace (ℝ × ℝ) := TopologyByExample.PolishSpaces.plane_finiteDimensional
theorem fact398 : TopologyByExample.DimAtMostOneSpace (ℕ → Bool) :=
  propLogic2 _ _ fact389 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-dim-at-most-one» (X := (ℕ → Bool)))
theorem fact399 : TopologyByExample.FiniteDimensionalSpace (ℕ → Bool) :=
  propLogic1 _ _ fact398 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (ℕ → Bool)))
theorem fact400 : TopologyByExample.FiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact397 fact399 («conditional_rule.sum-finite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact401 : ¬(TopologyByExample.HasCountableDispersionSet (ℝ × ℝ)) := TopologyByExample.PolishSpaces.plane_not_hasCountableDispersionSet
theorem fact402 : ¬(TopologyByExample.HasCountableDispersionSet ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact401 («conditional_rule.sum-has-countable-dispersion-set» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact403 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact404 : PreconnectedSpace ℝ :=
  propLogic2 _ _ fact403 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact405 : LocallyCompactSpace ℝ :=
  propLogic10 _ _ _ fact404 fact386 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact406 : LocallyCompactSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact405 fact405 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (ℝ)) (Y := (ℝ)))
theorem fact407 : LocallyCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact406 fact286 («conditional_rule.sum-locally-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact408 : ¬(PreconnectedSpace Bool) :=
  propLogic0 _ _ _ fact262 fact274 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact409 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic65 _ _ _ fact408 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
theorem fact410 : ¬(LocallyConnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ fact409 («conditional_rule.sum-locally-connected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact411 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact412 : ¬(TopologyByExample.PunctiformSpace (ℝ × ℝ)) :=
  have _h646 : Nonempty ℝ := condition369
  have _h647 : Nonempty ℝ := condition369
  propLogic66 _ _ fact411 («conditional_rule.product-punctiform-reflects» (X := (ℝ)) (Y := (ℝ)))
theorem fact413 : ¬(TopologyByExample.PunctiformSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact412 («conditional_rule.sum-punctiform» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact414 : ¬(TopologyByExample.ScatteredSpace (ℕ → Bool)) :=
  propLogic36 _ _ fact274 («conditional_rule.countable-power-scattered» (X := (Bool)))
theorem fact415 : ¬(TopologyByExample.ScatteredSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic42 _ _ _ fact414 («conditional_rule.sum-scattered» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact416 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact386 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact417 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact418 : TopologicalSpace.SeparableSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact417 fact417 (fun _ _ ↦ «conditional_rule.product-separable» (X := (ℝ)) (Y := (ℝ)))
theorem fact419 : TopologicalSpace.SeparableSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact418 fact305 («conditional_rule.sum-separable» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact420 : SigmaCompactSpace ℝ ∧ WeaklyLocallyCompactSpace ℝ := TopologyByExample.RealLine.sigmaLocallyCompact
theorem fact421 : SigmaCompactSpace ℝ :=
  propLogic2 _ _ fact420 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-sigma-compact» (X := (ℝ)) (h1 := h1))
theorem fact422 : SigmaCompactSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact421 fact421 (fun _ _ ↦ «conditional_rule.product-sigma-compact.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact423 : SigmaCompactSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact422 fact294 («conditional_rule.sum-sigma-compact» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact424 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic3 _ _ fact411 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact425 : ¬(TotallyDisconnectedSpace (ℝ × ℝ)) :=
  have _h672 : Nonempty ℝ := condition369
  have _h673 : Nonempty ℝ := condition369
  propLogic62 _ _ fact424 («conditional_rule.product-totally-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact426 : ¬(TotallyDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact425 («conditional_rule.sum-totally-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact427 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
theorem fact428 : ¬(Subsingleton ℝ) :=
  have _h680 : Nonempty ℝ := condition369
  propLogic3 _ _ fact427 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact429 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ℝ) :=
  propLogic26 _ _ _ fact403 fact428 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (ℝ)))
theorem fact430 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (ℝ × ℝ)) :=
  have _h683 : Nonempty ℝ := condition369
  have _h684 : Nonempty ℝ := condition369
  propLogic62 _ _ fact429 («conditional_rule.product-totally-path-disconnected» (X := (ℝ)) (Y := (ℝ)))
theorem fact431 : ¬(TopologyByExample.TotallyPathDisconnectedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact430 («conditional_rule.sum-totally-path-disconnected» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact432 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic3 _ _ fact424 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact433 : ¬(TotallySeparatedSpace (ℝ × ℝ)) :=
  have _h691 : Nonempty ℝ := condition369
  have _h692 : Nonempty ℝ := condition369
  propLogic62 _ _ fact432 («conditional_rule.product-totally-separated» (X := (ℝ)) (Y := (ℝ)))
theorem fact434 : ¬(TotallySeparatedSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact433 («conditional_rule.sum-totally-separated» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact435 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact436 : CompletelyRegularSpace ℝ :=
  propLogic1 _ _ fact435 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℝ)))
theorem fact437 : RegularSpace ℝ :=
  propLogic1 _ _ fact436 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (ℝ)))
theorem fact438 : RegularSpace (ℝ × ℝ) :=
  propLogic63 _ _ fact437 fact437 (fun _ _ ↦ «conditional_rule.product-regular.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact439 : TopologyByExample.SigmaLocallyFiniteBase ℝ :=
  propLogic1 _ _ fact416 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (ℝ)))
theorem fact440 : TopologyByExample.SigmaLocallyFiniteBase (ℝ × ℝ) :=
  propLogic63 _ _ fact439 fact439 (fun _ _ ↦ «conditional_rule.product-sigma-locally-finite-base.forward» (X := (ℝ)) (Y := (ℝ)))
theorem fact441 : NormalSpace (ℝ × ℝ) :=
  propLogic12 _ _ _ fact438 fact440 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-normal» (X := (ℝ × ℝ)))
theorem fact442 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℝ × ℝ) :=
  propLogic11 _ _ _ fact441 fact397 (fun _ _ ↦ «conditional_rule.normal-finite-dimensional-implies-weakly-infinite-dimensional» (X := (ℝ × ℝ)))
theorem fact443 : ∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder := TopologyByExample.CompactHausdorff.cantorSet_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact444 : CompletelyNormalSpace (ℕ → Bool) := by
  first
  | infer_instance
  |
    have h712 : (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) → (CompletelyNormalSpace (ℕ → Bool)) := by
      clear * -
      let X : Type _ := ℕ → Bool
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace (ℕ → Bool))
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace (ℕ → Bool))
    have h711 : CompletelyNormalSpace (ℕ → Bool) := propLogic2 (CompletelyNormalSpace (ℕ → Bool)) (∃ o : LinearOrder (ℕ → Bool), @OrderTopology (ℕ → Bool) _ o.toPreorder) fact443 h712
    exact h711
theorem fact445 : TopologyByExample.WeaklyInfiniteDimensionalSpace (ℕ → Bool) :=
  propLogic17 _ _ _ _ fact379 fact444 fact390 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (ℕ → Bool)))
theorem fact446 : TopologyByExample.WeaklyInfiniteDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool)) :=
  propLogic35 _ _ _ fact442 fact445 («conditional_rule.sum-weakly-infinite-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact447 : ¬(IndiscreteTopology ℝ) :=
  propLogic3 _ _ fact368 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (ℝ)))
theorem fact448 : ¬(ZeroDimensionalSpace ℝ) :=
  propLogic33 _ _ _ fact404 fact447 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (ℝ)))
theorem fact449 : ¬(ZeroDimensionalSpace (ℝ × ℝ)) :=
  have _h721 : Nonempty ℝ := condition369
  have _h722 : Nonempty ℝ := condition369
  propLogic62 _ _ fact448 («conditional_rule.product-zero-dimensional» (X := (ℝ)) (Y := (ℝ)))
theorem fact450 : ¬(ZeroDimensionalSpace ((ℝ × ℝ) ⊕ (ℕ → Bool))) :=
  propLogic41 _ _ _ fact449 («conditional_rule.sum-zero-dimensional» (X := (ℝ × ℝ)) (Y := (ℕ → Bool)))
theorem fact451 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact452 : CompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact451 fact451 («conditional_rule.sum-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact453 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact454 : WeaklyLocallyCompactSpace unitInterval :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (unitInterval)))
theorem fact455 : TopologicalSpace.IsCompletelyMetrizableSpace unitInterval :=
  propLogic12 _ _ _ fact453 fact454 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (unitInterval)))
theorem fact456 : TopologicalSpace.IsCompletelyMetrizableSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact455 fact455 («conditional_rule.sum-completely-metrizable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact457 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact458 : TopologyByExample.CountableDimensionalSpace unitInterval :=
  propLogic2 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-countable-dimensional» (X := (unitInterval)))
theorem fact459 : TopologyByExample.CountableDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact458 fact458 («conditional_rule.sum-countable-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact460 : TopologyByExample.DimAtMostOneSpace unitInterval := TopologyByExample.PolishSpaces.unitInterval_dimAtMostOne
theorem fact461 : TopologyByExample.DimAtMostOneSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact460 fact460 («conditional_rule.sum-dim-at-most-one» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact462 : TopologyByExample.EmbeddableInRealLine (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact457 fact457 («conditional_rule.sum-embeddable-in-real-line» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact463 : TopologyByExample.FiniteDimensionalSpace unitInterval :=
  propLogic1 _ _ fact460 (fun _ ↦ «conditional_rule.dim-at-most-one-implies-finite-dimensional» (X := (unitInterval)))
theorem fact464 : TopologyByExample.FiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact463 fact463 («conditional_rule.sum-finite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact465 : TopologyByExample.HasCountableDispersionSet unitInterval :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-has-countable-dispersion-set» (X := (unitInterval)))
theorem fact466 : TopologyByExample.HasCountableDispersionSet (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact465 fact465 («conditional_rule.sum-has-countable-dispersion-set» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact467 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact468 : PreconnectedSpace unitInterval :=
  propLogic2 _ _ fact467 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact469 : T2Space unitInterval :=
  propLogic1 _ _ fact453 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact470 : T1Space unitInterval :=
  propLogic2 _ _ fact469 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact471 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact472 : ¬(Subsingleton unitInterval) :=
  propLogic3 _ _ fact471 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact473 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic24 _ _ _ _ fact468 fact470 fact472 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact474 : ¬(TopologyByExample.HasIsolatedPoint (unitInterval ⊕ unitInterval)) :=
  propLogic68 _ _ fact473 fact473 («conditional_rule.sum-has-isolated-point-clauses» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact475 : ∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder := TopologyByExample.CompactHausdorff.unitInterval_linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact476 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := by
  first
  | infer_instance
  | exact ⟨inferInstance, inferInstance⟩
  |
    have h762 : (((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder))) := by
      clear * -
      let X : Type _ := unitInterval
      let Y : Type _ := unitInterval
      exact («conditional_rule.sum-linearly-orderable-compact» (X := X) (Y := Y) : ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)) ∧ ((CompactSpace unitInterval) → (CompactSpace unitInterval) → (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) → (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder)))
    have h761 : ∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder := propLogic69 (CompactSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) (∃ o : LinearOrder (unitInterval ⊕ unitInterval), @OrderTopology (unitInterval ⊕ unitInterval) _ o.toPreorder) fact451 fact451 fact475 fact475 h762
    exact h761
theorem fact477 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact478 : LocallyCompactSpace unitInterval :=
  propLogic11 _ _ _ fact477 fact451 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-locally-compact» (X := (unitInterval)))
theorem fact479 : LocallyCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact478 fact478 («conditional_rule.sum-locally-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact480 : LocallyConnectedSpace unitInterval :=
  propLogic1 _ _ fact477 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
theorem fact481 : LocallyConnectedSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact480 fact480 («conditional_rule.sum-locally-connected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact482 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact483 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic26 _ _ _ fact468 fact482 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact484 : ¬(TopologyByExample.OpenOrbitsSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact483 («conditional_rule.sum-open-orbits» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact485 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact486 : ¬(TopologyByExample.PunctiformSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact485 («conditional_rule.sum-punctiform» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact487 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact488 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic29 _ _ fact487 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact489 : TopologicalSpace.SeparableSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact488 fact488 («conditional_rule.sum-separable» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact490 : SigmaCompactSpace unitInterval :=
  propLogic1 _ _ fact451 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (unitInterval)))
theorem fact491 : SigmaCompactSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact490 fact490 («conditional_rule.sum-sigma-compact» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact492 : T1Space (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact470 fact470 («conditional_rule.sum-t1» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact493 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic3 _ _ fact485 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact494 : ¬(TotallyDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact493 («conditional_rule.sum-totally-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact495 : TopologyByExample.LocallyArcConnectedSpace unitInterval := TopologyByExample.locallyArcConnectedSpace_unitInterval
theorem fact496 : LocallyPathConnectedSpace unitInterval :=
  propLogic1 _ _ fact495 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (unitInterval)))
theorem fact497 : ¬(DiscreteTopology unitInterval) :=
  propLogic3 _ _ fact487 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact498 : ¬(TopologyByExample.TotallyPathDisconnectedSpace unitInterval) :=
  propLogic6 _ _ _ fact496 fact497 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-locally-path-connected-implies-discrete» (X := (unitInterval)))
theorem fact499 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact498 («conditional_rule.sum-totally-path-disconnected» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact500 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic3 _ _ fact493 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
theorem fact501 : ¬(TotallySeparatedSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact500 («conditional_rule.sum-totally-separated» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact502 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact457 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact503 : CompletelyNormalSpace unitInterval := by
  first
  | infer_instance
  |
    have h808 : (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) → (CompletelyNormalSpace unitInterval) := by
      clear * -
      let X : Type _ := unitInterval
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := h1) : CompletelyNormalSpace unitInterval)
      | exact («conditional_rule.linearly-orderable-implies-completely-normal» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : CompletelyNormalSpace unitInterval)
    have h807 : CompletelyNormalSpace unitInterval := propLogic2 (CompletelyNormalSpace unitInterval) (∃ o : LinearOrder unitInterval, @OrderTopology unitInterval _ o.toPreorder) fact475 h808
    exact h807
theorem fact504 : TopologyByExample.WeaklyInfiniteDimensionalSpace unitInterval :=
  propLogic17 _ _ _ _ fact502 fact503 fact458 (fun _ _ _ ↦ «conditional_rule.countable-dimensional-second-countable-completely-normal-implies-weakly-infinite-dimensional» (X := (unitInterval)))
theorem fact505 : TopologyByExample.WeaklyInfiniteDimensionalSpace (unitInterval ⊕ unitInterval) :=
  propLogic67 _ _ fact504 fact504 («conditional_rule.sum-weakly-infinite-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
theorem fact506 : T0Space unitInterval :=
  propLogic2 _ _ fact470 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact507 : ¬(ZeroDimensionalSpace unitInterval) :=
  propLogic26 _ _ _ fact506 fact500 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (unitInterval)))
theorem fact508 : ¬(ZeroDimensionalSpace (unitInterval ⊕ unitInterval)) :=
  propLogic62 _ _ fact507 («conditional_rule.sum-zero-dimensional» (X := (unitInterval)) (Y := (unitInterval)))
end TopologyByExample.Slices.PolishSpaces.Witnesses.Shared00
