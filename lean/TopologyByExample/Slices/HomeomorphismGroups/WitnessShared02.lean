/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.FortissimoCardinalities
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.UnitInterval
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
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
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactOrbitExamples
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
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
import TopologyByExample.Theorems.DoubleJones
import TopologyByExample.Theorems.Dowker
import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
import TopologyByExample.Theorems.DowkerAlephTwo.Topology
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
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
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact1 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic2 _ _ _ fact1 fact2 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact4 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact5 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact6 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic1 _ _ fact4 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact7 : PreconnectedSpace Circle :=
  propLogic14 _ _ fact6 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact8 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact9 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact10 : ¬(DiscreteTopology Circle) :=
  propLogic13 _ _ fact9 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact11 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact12 : ¬(Countable Circle) :=
  propLogic57 _ _ _ fact10 fact11 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact13 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact14 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact15 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic56 _ _ _ _ fact13 fact5 fact14 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact16 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic8 _ _ _ fact15 fact12 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact17 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact18 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic13 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact19 : TopologyByExample.HomogeneousSpace Circle :=
  propLogic1 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Circle)))
theorem fact20 : ¬(TopologyByExample.HasIsolatedPoint Circle) :=
  propLogic34 _ _ _ fact19 fact10 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition21 : Nonempty Circle := by
  have h25 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h25
theorem fact22 : ¬(Subsingleton Circle) :=
  have _h26 : Nonempty Circle := condition21
  propLogic7 _ _ fact8 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact23 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic15 _ _ _ fact0 fact22 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact24 : LocallyConnectedSpace Circle :=
  propLogic1 _ _ fact13 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
theorem fact25 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact26 : TopologyByExample.StronglyLocallyHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_slh
theorem fact27 : TopologyByExample.OpenOrbitsSpace Circle :=
  propLogic14 _ _ fact26 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle)))
theorem fact28 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact29 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic7 _ _ fact18 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact30 : TopologicalSpace.SeparableSpace Circle :=
  propLogic48 _ _ _ fact13 fact5 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact31 : SecondCountableTopology Circle :=
  propLogic28 _ _ _ fact25 fact30 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact32 : T0Space Circle :=
  propLogic48 _ _ _ fact30 fact11 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact33 : T2Space Circle :=
  propLogic1 _ _ fact25 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact34 : T1Space Circle :=
  propLogic14 _ _ fact33 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact35 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic7 _ _ fact28 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact36 : ¬(TotallySeparatedSpace Circle) :=
  propLogic7 _ _ fact35 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact37 : FirstCountableTopology TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instFirstCountableTopology
theorem fact38 : FirstCountableTopology (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ fact37 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact39 : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instSeparableSpace
theorem fact40 : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology
theorem fact41 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SorgenfreyLine) :=
  propLogic53 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact42 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic3 _ _ fact41 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact43 : T2Space TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instT2Space
theorem fact44 : T1Space TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact45 : T0Space TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ fact44 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact46 : T0Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ fact45 («conditional_rule.countable-power-t0» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact47 : T1Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ fact44 («conditional_rule.countable-power-t1» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact48 : T2Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ fact43 («conditional_rule.countable-power-t2» (X := (TopologyByExample.SorgenfreyLine)))
theorem fact49 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
theorem fact50 : TopologyByExample.AdmitsTopologicalGroupStructure Bool := TopologyByExample.PolishSpaces.bool_admitsTopologicalGroupStructure
theorem fact51 : Finite Bool :=
  have h67 : Finite Bool := inferInstance
  let : Finite Bool := h67
  (by
    let X := Bool
    let h_finite := h67
    exact (inferInstance))
theorem fact52 : AlexandrovDiscrete Bool :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (Bool)))
theorem fact53 : TopologyByExample.BihomogeneousSpace Bool :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Bool)))
theorem fact54 : CompactSpace Bool :=
  propLogic14 _ _ fact51 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Bool)))
theorem fact55 : DiscreteTopology Bool :=
  (by
    let X := Bool
    exact (inferInstance))
theorem fact56 : TopologyByExample.CompactOpenHomeoGroup Bool :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Bool)))
theorem fact57 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
theorem fact58 : ¬(Subsingleton Bool) :=
  have h80 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h80
  (by
    let X := Bool
    let h_nontrivial := h80
    exact (not_subsingleton X))
theorem fact59 : ¬(PreconnectedSpace Bool) :=
  propLogic2 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (Bool)))
theorem fact60 : TopologyByExample.CountableDenseHomogeneousSpace Bool :=
  propLogic14 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Bool)))
theorem fact61 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
theorem fact62 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic14 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
theorem fact63 : TopologyByExample.EmbeddableInRealLine Bool := TopologyByExample.PolishSpaces.bool_embeddableInRealLine
theorem fact64 : TopologyByExample.FinitelyManyOrbitsSpace Bool :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Bool)))
theorem fact65 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Bool) :=
  propLogic15 _ _ _ fact55 fact58 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Bool)))
theorem fact66 : TopologyByExample.HomogeneousSpace Bool :=
  propLogic1 _ _ fact53 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Bool)))
theorem fact67 : LocallyCompactSpace Bool :=
  propLogic1 _ _ fact52 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-compact» (X := (Bool)))
theorem fact68 : TopologicalSpace.MetrizableSpace Bool :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Bool)))
theorem fact69 : TopologyByExample.StronglyLocallyHomogeneousSpace Bool :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (Bool)))
theorem fact70 : TopologyByExample.OpenOrbitsSpace Bool :=
  propLogic14 _ _ fact69 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Bool)))
theorem fact71 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic67 _ _ _ fact65 fact50 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
theorem fact72 : TopologyByExample.ScatteredSpace Bool :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (Bool)))
theorem fact73 : SecondCountableTopology Bool :=
  propLogic1 _ _ fact63 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Bool)))
theorem fact74 : TopologicalSpace.SeparableSpace Bool :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
theorem fact75 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
theorem fact76 : T0Space Bool :=
  propLogic1 _ _ fact72 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (Bool)))
theorem fact77 : T2Space Bool :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Bool)))
theorem fact78 : T1Space Bool :=
  propLogic14 _ _ fact77 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Bool)))
theorem fact79 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
theorem fact80 : TotallyDisconnectedSpace Bool :=
  propLogic68 _ _ _ _ fact54 fact63 fact60 (fun _ _ _ ↦ «conditional_rule.compact-embeddable-in-real-line-cdh-implies-td» (X := (Bool)))
theorem fact81 : ZeroDimensionalSpace Bool :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
theorem fact82 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.HomeoGroups.fortTwoToC_almostDiscrete
theorem fact83 : TopologyByExample.EberleinCompactSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.eberleinCompactSpace
theorem fact84 : TopologyByExample.CorsonCompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ fact83 (fun _ ↦ «conditional_rule.eberlein-compact-implies-corson-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact85 : CompactSpace TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ fact84 (fun _ ↦ «conditional_rule.corson-compact-implies-compact» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact86 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.FortTwoToC.Space) := TopologyByExample.FortTwoToC.not_weightAtMostContinuum
theorem fact87 : ¬(Countable TopologyByExample.FortTwoToC.Space) :=
  propLogic13 _ _ fact86 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.FortTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ fact82 fact87 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)) (h2 := h2))
theorem fact89 : TopologyByExample.ScatteredSpace TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.scatteredSpace
theorem fact90 : ¬(TopologyByExample.DyadicSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic8 _ _ _ fact89 fact87 (fun _ _ ↦ «conditional_rule.dyadic-scattered-implies-countable» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact82 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact92 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic60 _ _ _ fact85 fact90 (fun _ _ ↦ «conditional_rule.compact-metrizable-implies-dyadic» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact93 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.FortTwoToC.Space) :=
  propLogic7 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact94 : T0Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact95 : T2Space TopologyByExample.FortTwoToC.Space :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.corson-compact-implies-t2» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact96 : T1Space TopologyByExample.FortTwoToC.Space :=
  propLogic14 _ _ fact95 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FortTwoToC.Space)))
theorem fact97 : TopologyByExample.AlmostDiscreteSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  have h149 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h149
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h149
    exact (TopologyByExample.Fortissimo.almostDiscreteSpace))
theorem fact98 : TopologyByExample.ScatteredSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact99 : ZeroDimensionalSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.zeroDimensionalSpace))
theorem fact100 : CompletelyRegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic14 _ _ fact99 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact101 : RegularSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact100 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact102 : R0Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic14 _ _ fact101 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact103 : T0Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact98 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact104 : T1Space (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic36 _ _ _ fact102 fact103 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact105 : ¬(Countable (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  have h164 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h164
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h164
    exact (TopologyByExample.Fortissimo.not_countable))
theorem fact106 : ¬(Finite (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic7 _ _ fact105 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact107 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic24 _ _ _ _ fact98 fact104 fact106 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact108 : TopologyByExample.AnticompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.anticompactSpace))
theorem fact109 : ¬(SigmaCompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic60 _ _ _ fact108 fact105 (fun _ _ ↦ «conditional_rule.anticompact-sigma-compact-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact110 : ¬(CompactSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic13 _ _ fact109 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact111 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic19 _ _ _ fact98 fact108 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact112 : ¬(∀ S : Set (Set (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic60 _ _ _ fact97 fact105 (fun _ h2 ↦ «conditional_rule.almost-discrete-countable-chain-condition-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) (h2 := h2))
theorem fact113 : TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact114 : ¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic8 _ _ _ fact113 fact105 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact115 : ¬(ExtremallyDisconnected (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  have h182 : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := TopologyByExample.FortissimoCardinalities.alephOne_uncountable
  let : Uncountable TopologyByExample.FortissimoCardinalities.AlephOne := h182
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    let h_uncountable := h182
    exact (TopologyByExample.Fortissimo.not_extremallyDisconnected))
theorem fact116 : ¬(DiscreteTopology (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic13 _ _ fact115 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact117 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic8 _ _ _ fact113 fact106 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact118 : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  propLogic1 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact119 : LindelofSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne) :=
  (by
    let X := TopologyByExample.FortissimoCardinalities.AlephOne
    exact (TopologyByExample.Fortissimo.lindelofSpace))
theorem fact120 : ¬(TopologicalSpace.SeparableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact121 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic30 _ _ _ fact119 fact120 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact122 : ¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic69 _ _ fact97 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact123 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic42 _ _ _ fact113 fact106 (fun _ _ ↦ «conditional_rule.finitely-many-orbits-rigid-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact124 : ¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)) :=
  propLogic35 _ _ _ _ fact101 fact98 fact106 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Fortissimo TopologyByExample.FortissimoCardinalities.AlephOne)))
theorem fact125 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact126 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact127 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic14 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact128 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact129 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ fact128 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact130 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ _ fact125 fact127 fact129 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact131 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact132 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic14 _ _ fact131 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact133 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact132 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact134 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic14 _ _ fact133 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact135 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact136 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic29 _ _ _ fact126 fact135 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact137 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ _ fact136 fact125 fact129 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact138 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ fact132 fact128 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact139 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact134 fact138 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact140 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic32 _ _ _ _ fact125 fact127 fact129 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact141 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact142 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact143 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact144 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic35 _ _ _ _ fact136 fact125 fact129 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact145 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact146 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact147 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
theorem fact148 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℚ) :=
  propLogic2 _ _ _ fact146 fact147 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℚ)))
theorem fact149 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact150 : ¬(CompactSpace ℚ) :=
  propLogic13 _ _ fact149 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact151 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact152 : CompletelyRegularSpace ℚ :=
  propLogic1 _ _ fact145 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (ℚ)))
theorem fact153 : Countable ℚ := inferInstance
theorem fact154 : ¬(DiscreteTopology ℚ) :=
  propLogic13 _ _ fact149 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact155 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic49 _ _ _ fact153 fact154 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
theorem fact156 : ¬(TopologyByExample.CountableHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_countableHomeo
theorem fact157 : ¬(Finite ℚ) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact158 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℚ) :=
  propLogic7 _ _ fact156 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℚ)))
theorem fact159 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic1 _ _ fact146 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact160 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic14 _ _ fact159 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
theorem fact161 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact162 : FirstCountableTopology ℚ :=
  propLogic14 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (ℚ)))
theorem fact163 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition164 : Nonempty ℚ := by
  have h249 : Nonempty ℚ := inferInstance
  exact h249
theorem fact165 : ¬(Subsingleton ℚ) :=
  have _h250 : Nonempty ℚ := condition164
  propLogic7 _ _ fact163 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact166 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic15 _ _ _ fact145 fact165 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
theorem fact167 : TopologyByExample.NowhereLocallyCompactSpace ℚ :=
  propLogic70 _ _ _ fact159 fact149 (fun _ h2 ↦ «conditional_rule.homogeneous-not-weakly-locally-compact-implies-nowhere-locally-compact» (X := (ℚ)) (h2 := h2))
theorem fact168 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact169 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic14 _ _ fact168 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact170 : ¬(TopologyByExample.RigidSpace ℚ) :=
  propLogic7 _ _ fact151 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℚ)))
theorem fact171 : SecondCountableTopology ℚ :=
  propLogic36 _ _ _ fact153 fact162 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (ℚ)))
theorem fact172 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact173 : T2Space ℚ :=
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact174 : T1Space ℚ :=
  propLogic14 _ _ fact173 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact175 : T0Space ℚ :=
  propLogic14 _ _ fact174 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact176 : ZeroDimensionalSpace ℚ :=
  propLogic48 _ _ _ fact153 fact152 (fun _ _ ↦ «conditional_rule.countable-completely-regular-implies-zero-dimensional» (X := (ℚ)))
theorem fact177 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.abelian
theorem fact178 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact179 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact180 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact181 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem fact182 : ¬(R0Space TopologyByExample.RightOrderIntegers) :=
  propLogic45 _ _ _ fact180 fact181 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact183 : ¬(RegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact182 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact184 : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic13 _ _ fact183 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact185 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact186 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_cdh
theorem fact187 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.countableHomeo
theorem fact188 : ¬(DiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact189 : ¬(Finite TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact190 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_torsion
theorem fact191 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.RightOrderIntegers) :=
  propLogic13 _ _ fact190 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact192 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact193 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic14 _ _ fact192 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact194 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic14 _ _ fact193 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact195 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact196 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic62 _ _ _ fact192 fact195 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact197 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact181 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact198 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.RightOrderIntegers) :=
  propLogic13 _ _ fact197 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact199 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact193 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact200 : ¬(TopologyByExample.RigidSpace TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact179 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact201 : TopologicalSpace.SeparableSpace TopologyByExample.RightOrderIntegers :=
  propLogic71 _ _ fact186 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.RightOrderIntegers)) (h1 := h1))
theorem fact202 : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogic7 _ _ fact197 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact203 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
theorem fact204 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact205 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic14 _ _ fact204 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact206 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact207 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic14 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact208 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.ThreePointDiscrete :=
  propLogic14 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact209 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact210 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic14 _ _ fact209 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact211 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact212 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact213 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogic15 _ _ _ fact206 fact212 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact214 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact215 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact216 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact217 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact216 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact218 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact214 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact219 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic14 _ _ fact218 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact220 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact209 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact222 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact223 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact224 : T2Space unitInterval :=
  propLogic1 _ _ fact223 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact225 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic28 _ _ _ fact222 fact224 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact226 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact227 : PreconnectedSpace unitInterval :=
  propLogic14 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact228 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact229 : ¬(DiscreteTopology unitInterval) :=
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact230 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact231 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact232 : T1Space unitInterval :=
  propLogic14 _ _ fact224 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact233 : ¬(Subsingleton unitInterval) :=
  propLogic7 _ _ fact221 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact234 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic43 _ _ _ _ fact227 fact232 fact233 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact235 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic1 _ _ fact226 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact236 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact237 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic46 _ _ _ fact227 fact236 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact238 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact239 : SecondCountableTopology unitInterval :=
  propLogic1 _ _ fact230 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact240 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic71 _ _ fact228 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact241 : T0Space unitInterval :=
  propLogic14 _ _ fact232 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact242 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic7 _ _ fact238 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact243 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic7 _ _ fact242 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
