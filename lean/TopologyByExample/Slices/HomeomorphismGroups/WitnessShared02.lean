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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.CountableCofinalityTopology
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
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
public import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffProperties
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
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
public import TopologyByExample.Theorems.OrderedOrbitCounts
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
import TopologyByExample.Theorems.PortAdjunction
public import TopologyByExample.Theorems.PowerGroups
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
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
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
theorem fact0 : TopologyByExample.AlmostDiscreteSpace TopologyByExample.Appert := TopologyByExample.Appert.almostDiscreteSpace
theorem fact1 : TopologyByExample.ScatteredSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-scattered» (X := (TopologyByExample.Appert)))
theorem fact2 : TotallySeparatedSpace TopologyByExample.Appert := TopologyByExample.Appert.totallySeparatedSpace
theorem fact3 : T2Space TopologyByExample.Appert :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.Appert)))
theorem fact4 : T1Space TopologyByExample.Appert :=
  propLogic7 _ _ fact3 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.Appert)))
theorem fact5 : ¬(ExtremallyDisconnected TopologyByExample.Appert) := TopologyByExample.Appert.not_extremallyDisconnected
theorem fact6 : ¬(DiscreteTopology TopologyByExample.Appert) :=
  propLogic9 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-extremally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact7 : ¬(AlexandrovDiscrete TopologyByExample.Appert) :=
  propLogic30 _ _ _ fact4 fact6 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact8 : ¬(Finite TopologyByExample.Appert) :=
  propLogic2 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-alexandrov» (X := (TopologyByExample.Appert)))
theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic56 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact10 : TopologyByExample.AnticompactSpace TopologyByExample.Appert := TopologyByExample.Appert.anticompactSpace
theorem fact11 : ¬(WeaklyLocallyCompactSpace TopologyByExample.Appert) :=
  propLogic57 _ _ _ _ fact10 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.anticompact-t1-weakly-locally-compact-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact12 : ¬(CompactSpace TopologyByExample.Appert) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.Appert)))
theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert :=
  propLogic13 _ _ _ fact1 fact10 (fun _ _ ↦ «conditional_rule.scattered-anticompact-implies-compact-open-homeo-group» (X := (TopologyByExample.Appert)))
theorem fact14 : CompletelyNormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-completely-normal» (X := (TopologyByExample.Appert)))
theorem fact15 : NormalSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.completely-normal-implies-normal» (X := (TopologyByExample.Appert)))
theorem fact16 : Countable TopologyByExample.Appert := inferInstance
theorem fact17 : SigmaCompactSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact16 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (TopologyByExample.Appert)))
theorem fact18 : TotallyDisconnectedSpace TopologyByExample.Appert :=
  propLogic7 _ _ fact2 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.Appert)))
theorem fact19 : ZeroDimensionalSpace TopologyByExample.Appert :=
  propLogic58 _ _ _ _ _ fact15 fact3 fact17 fact18 (fun _ _ _ _ ↦ «conditional_rule.normal-hausdorff-sigma-compact-totally-disconnected-implies-zero-dimensional» (X := (TopologyByExample.Appert)))
theorem fact20 : CompletelyRegularSpace TopologyByExample.Appert :=
  propLogic7 _ _ fact19 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.Appert)))
theorem fact21 : ¬(PreconnectedSpace TopologyByExample.Appert) :=
  propLogic30 _ _ _ fact18 fact6 (fun _ _ ↦ «conditional_rule.connected-totally-disconnected-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact22 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-finitely-many-orbits» (X := (TopologyByExample.Appert)))
theorem fact23 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic59 _ _ _ _ _ fact19 fact3 fact22 fact8 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-t2-few-orbits-countable-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact24 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic60 _ _ _ _ fact1 fact4 fact8 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.Appert)))
theorem fact25 : TopologyByExample.SequentiallyDiscreteSpace TopologyByExample.Appert :=
  propLogic14 _ _ _ fact10 fact4 (fun _ _ ↦ «conditional_rule.anticompact-t1-implies-sequentially-discrete» (X := (TopologyByExample.Appert)))
theorem fact26 : ¬(FrechetUrysohnSpace TopologyByExample.Appert) :=
  propLogic15 _ _ _ fact25 fact6 (fun _ _ ↦ «conditional_rule.sequentially-discrete-frechet-urysohn-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact27 : ¬(FirstCountableTopology TopologyByExample.Appert) :=
  propLogic9 _ _ fact26 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.Appert)))
theorem fact28 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact27 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (TopologyByExample.Appert)))
theorem fact29 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert) :=
  propLogic61 _ _ fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-not-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact30 : RegularSpace TopologyByExample.Appert :=
  propLogic0 _ _ fact20 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.Appert)))
theorem fact31 : ¬(TopologyByExample.RigidSpace TopologyByExample.Appert) :=
  propLogic60 _ _ _ _ fact1 fact4 fact6 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.Appert)))
theorem fact32 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic2 _ _ fact29 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
theorem fact33 : T0Space TopologyByExample.Appert :=
  propLogic0 _ _ fact1 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.Appert)))
theorem fact34 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert) :=
  propLogic62 _ _ _ _ fact30 fact1 fact8 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition35 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h62 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h62
theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h63 : Nontrivial (WithDiscreteTopology ℝ) := condition35
  propLogic63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact37 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact38 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact37 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact39 : TopologyByExample.BihomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact41 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h73 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h73
  have h74 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h73
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h74
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h73
    let h_infinite := h74
    exact (Infinite.not_finite))
theorem fact42 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact40 fact41 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact43 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact42 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact44 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact45 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact45 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact47 («conditional_rule.countable-power-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact49 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact50 : TopologyByExample.HomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact49 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact51 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic64 _ _ _ _ fact42 («conditional_rule.countable-power-polish-clauses» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition52 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h94 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h94
theorem fact53 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h95 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition52
  propLogic65 _ _ _ _ _ fact46 fact48 fact50 fact51 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact54 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact55 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic5 _ _ _ fact40 fact54 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact56 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact55 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact57 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h108 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h108
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h108
    exact (not_countable))
theorem fact58 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact40 fact57 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact59 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact58 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact60 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact59 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact61 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic66 _ _ fact60 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h114 : Nontrivial (WithDiscreteTopology ℝ) := condition35
  propLogic67 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact63 : ¬(DiscreteTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact54 («conditional_rule.countable-power-discrete» (X := (WithDiscreteTopology ℝ)))
theorem fact64 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact40 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact65 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic40 _ _ _ fact64 fact57 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact66 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic6 _ _ fact65 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact67 : ¬(Finite (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact66 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact69 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact50 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact70 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact40 fact54 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact71 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact70 («conditional_rule.countable-power-hfpp-reflects» (X := (WithDiscreteTopology ℝ)))
theorem fact72 : ¬(LocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact42 («conditional_rule.countable-power-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact73 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact55 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact74 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact44 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact75 : TopologyByExample.OpenOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact76 : ¬(TopologyByExample.RigidSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h143 : Nontrivial (WithDiscreteTopology ℝ) := condition35
  propLogic68 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
theorem fact77 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact48 fact75 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact78 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact64 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact79 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact78 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact80 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact45 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact81 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact80 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact82 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h156 : Nontrivial (WithDiscreteTopology ℝ) := condition35
  propLogic69 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact83 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic13 _ _ _ fact47 fact78 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact84 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ fact83 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact85 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact84 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact86 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact83 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact87 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h167 : Nontrivial (WithDiscreteTopology ℝ) := condition35
  propLogic70 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact88 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
theorem fact89 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
theorem fact90 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact91 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact92 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact93 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
theorem fact94 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic71 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic46 _ _ _ _ _ fact88 fact89 fact92 fact94 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact96 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
theorem fact97 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact96 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact98 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
theorem fact99 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic72 _ _ fact98 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact100 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
theorem fact101 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact100 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact102 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic73 _ _ _ fact98 fact89 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact103 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact88 fact102 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact104 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ fact92 fact103 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact105 : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic51 _ _ _ fact88 fact94 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact106 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic15 _ _ _ fact92 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact107 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact108 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic48 _ _ _ _ fact88 fact92 fact96 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact109 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact101 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact110 : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact88 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact111 : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic19 _ _ _ fact109 fact110 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact112 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact99 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact113 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic9 _ _ fact112 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact114 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact92 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact115 : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact97 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact116 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact92 fact115 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact117 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
theorem fact118 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic13 _ _ _ fact100 fact114 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact119 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact120 : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ fact119 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact121 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
theorem fact122 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact123 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact121 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact124 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact125 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact124 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact126 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact127 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
theorem fact128 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact127 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact129 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact128 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact130 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic46 _ _ _ _ _ fact122 fact123 fact126 fact129 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact131 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic14 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact132 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
theorem fact133 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic72 _ _ fact132 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact134 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
theorem fact135 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact134 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact136 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact128 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact137 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic30 _ _ _ fact134 fact136 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact138 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact127 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact139 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic7 _ _ fact121 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact140 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact141 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic51 _ _ _ fact140 fact127 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact142 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic66 _ _ fact141 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact143 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic15 _ _ _ fact126 fact138 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact144 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic31 _ _ _ fact139 fact138 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact145 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic15 _ _ _ fact126 fact129 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact146 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact126 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact147 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic48 _ _ _ _ fact122 fact126 fact137 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact148 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact133 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact149 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic9 _ _ fact148 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact150 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact151 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact130 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact152 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic13 _ _ _ fact134 fact150 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact153 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact123 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact154 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact153 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact155 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic13 _ _ _ fact134 fact154 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact156 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ fact155 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact157 : TopologyByExample.AdmitsTopologicalGroupStructure Circle := TopologyByExample.PolishSpaces.circle_admitsTopologicalGroupStructure
theorem fact158 : TopologyByExample.BihomogeneousSpace Circle :=
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Circle)))
theorem fact159 : ¬(TopologyByExample.TorsionHomeomorphismGroup Circle) := TopologyByExample.HomeoGroups.circle_not_torsion
theorem fact160 : ¬(TopologyByExample.AbelianHomeomorphismGroup Circle) :=
  propLogic5 _ _ _ fact158 fact159 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition161 : Nonempty Circle := by
  have h286 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition162 : Nonempty unitInterval := by
  have h288 : Nonempty unitInterval := inferInstance
  exact h288
theorem fact163 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Circle × unitInterval)) :=
  have _h287 : Nonempty Circle := condition161
  have _h289 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact160 («conditional_rule.product-abelian-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact164 : TopologyByExample.ArcConnectedSpace Circle := TopologyByExample.arcConnectedSpace_circle
theorem fact165 : TopologyByExample.PathPreconnectedSpace Circle :=
  propLogic0 _ _ fact164 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Circle)))
theorem fact166 : PreconnectedSpace Circle :=
  propLogic7 _ _ fact165 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Circle)))
theorem fact167 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact168 : PreconnectedSpace unitInterval :=
  propLogic7 _ _ fact167 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact169 : PreconnectedSpace (Circle × unitInterval) :=
  propLogic14 _ _ _ fact166 fact168 (fun _ _ ↦ «conditional_rule.product-connected.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact170 : TopologyByExample.CWComplexSpace Circle := TopologyByExample.CWManifolds.circle_cwComplexSpace
theorem fact171 : CompactSpace Circle := TopologyByExample.Circle.compactSpace
theorem fact172 : TopologyByExample.DimAtMostOneSpace Circle := TopologyByExample.CWManifolds.circle_dimAtMostOne
theorem fact173 : TopologyByExample.FinitelyManyOrbitsSpace Circle :=
  propLogic21 _ _ _ _ fact170 fact171 fact172 (fun _ _ _ ↦ «conditional_rule.cw-compact-dim1-implies-finitely-many-orbits» (X := (Circle)))
theorem fact174 : ¬(∃ o : LinearOrder Circle, @OrderTopology Circle _ o.toPreorder) := TopologyByExample.CompactHausdorff.circle_not_linearlyOrderable
theorem fact175 : ¬(DiscreteTopology Circle) :=
  propLogic9 _ _ fact174 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (Circle)))
theorem fact176 : TopologyByExample.CountableDenseHomogeneousSpace Circle := TopologyByExample.PolishSpaces.circle_countableDenseHomogeneous
theorem fact177 : ¬(Countable Circle) :=
  propLogic20 _ _ _ fact175 fact176 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (Circle)) (h2 := h2))
theorem fact178 : ¬(TopologyByExample.CountableHomeomorphismGroup Circle) :=
  propLogic22 _ _ _ fact173 fact177 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (Circle)))
theorem fact179 : ¬(TopologyByExample.CountableHomeomorphismGroup (Circle × unitInterval)) :=
  have _h308 : Nonempty Circle := condition161
  have _h309 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact178 («conditional_rule.product-countable-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact180 : ¬(DiscreteTopology (Circle × unitInterval)) :=
  have _h312 : Nonempty unitInterval := condition162
  propLogic11 _ _ fact175 («conditional_rule.product-discrete-first-factor» (X := (Circle)) (Y := (unitInterval)))
theorem fact181 : ¬(Finite Circle) := TopologyByExample.Circle.not_finite
theorem fact182 : ¬(Finite (Circle × unitInterval)) :=
  have _h315 : Nonempty Circle := condition161
  have _h316 : Nonempty unitInterval := condition162
  propLogic75 _ _ _ fact181 («conditional_rule.product-finite» (X := (Circle)) (Y := (unitInterval)))
theorem fact183 : ¬(TopologyByExample.FiniteHomeomorphismGroup Circle) :=
  propLogic9 _ _ fact159 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Circle)))
theorem fact184 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Circle × unitInterval)) :=
  have _h321 : Nonempty Circle := condition161
  have _h322 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact183 («conditional_rule.product-finite-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact185 : TopologyByExample.FinitelyManyOrbitsSpace (Circle × unitInterval) := TopologyByExample.circle_prod_unitInterval_finitelyManyOrbits
theorem fact186 : ¬(ContractibleSpace Circle) := TopologyByExample.PolishSpaces.circle_not_contractible
theorem fact187 : ¬(Subsingleton Circle) :=
  have _h327 : Nonempty Circle := condition161
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-contractible» (X := (Circle)))
theorem fact188 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Circle) :=
  propLogic10 _ _ _ fact157 fact187 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (Circle)))
theorem fact189 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Circle × unitInterval)) :=
  have _h330 : Nonempty Circle := condition161
  have _h331 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact188 («conditional_rule.product-hfpp-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact190 : ¬(TopologyByExample.HomogeneousSpace (Circle × unitInterval)) := TopologyByExample.circle_prod_unitInterval_not_homogeneous
theorem fact191 : ¬(TopologyByExample.OpenOrbitsSpace (Circle × unitInterval)) :=
  propLogic76 _ _ _ fact169 fact190 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Circle × unitInterval)))
theorem fact192 : ¬(TopologyByExample.RigidSpace Circle) :=
  propLogic2 _ _ fact183 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Circle)))
theorem fact193 : ¬(TopologyByExample.RigidSpace (Circle × unitInterval)) :=
  have _h338 : Nonempty Circle := condition161
  have _h339 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact192 («conditional_rule.product-rigid-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact194 : TopologicalSpace.MetrizableSpace Circle := TopologyByExample.Circle.metrizableSpace
theorem fact195 : TopologicalSpace.SeparableSpace Circle :=
  propLogic23 _ _ _ fact170 fact171 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (Circle)))
theorem fact196 : SecondCountableTopology Circle :=
  propLogic14 _ _ _ fact194 fact195 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (Circle)))
theorem fact197 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact198 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact197 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact199 : SecondCountableTopology (Circle × unitInterval) :=
  propLogic14 _ _ _ fact196 fact198 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (Circle)) (Y := (unitInterval)))
theorem fact200 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Circle × unitInterval)) :=
  propLogic2 _ _ fact191 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Circle × unitInterval)))
theorem fact201 : T0Space Circle :=
  propLogic23 _ _ _ fact195 fact176 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (Circle)))
theorem fact202 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact203 : T2Space unitInterval :=
  propLogic0 _ _ fact202 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact204 : T1Space unitInterval :=
  propLogic7 _ _ fact203 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact205 : T0Space unitInterval :=
  propLogic7 _ _ fact204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact206 : T0Space (Circle × unitInterval) :=
  propLogic14 _ _ _ fact201 fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact207 : T2Space Circle :=
  propLogic0 _ _ fact194 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Circle)))
theorem fact208 : T1Space Circle :=
  propLogic7 _ _ fact207 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Circle)))
theorem fact209 : T1Space (Circle × unitInterval) :=
  propLogic14 _ _ _ fact208 fact204 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Circle)) (Y := (unitInterval)))
theorem fact210 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Circle × unitInterval)) :=
  have _h368 : Nonempty Circle := condition161
  have _h369 : Nonempty unitInterval := condition162
  propLogic74 _ _ _ fact159 («conditional_rule.product-torsion-homeo-reflects» (X := (Circle)) (Y := (unitInterval)))
theorem fact211 : ¬(TopologyByExample.PunctiformSpace Circle) := TopologyByExample.PolishSpaces.circle_not_punctiform
theorem fact212 : ¬(TotallyDisconnectedSpace Circle) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (Circle)))
theorem fact213 : ¬(TotallySeparatedSpace Circle) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (Circle)))
theorem fact214 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h376 : Nonempty Circle := condition161
  have _h377 : Nonempty unitInterval := condition162
  propLogic75 _ _ _ fact213 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
theorem fact215 : TopologyByExample.ScatteredSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.scatteredSpace
theorem fact216 : ∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder := TopologyByExample.ClosedOrdinalCPlus.linearlyOrderable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact217 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := by
  first
  | infer_instance
  |
    have h382 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) := by
      clear * -
      let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.ClosedOrdinalCPlus.Space)
    have h381 : T2Space TopologyByExample.ClosedOrdinalCPlus.Space := propLogic0 (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) (T2Space TopologyByExample.ClosedOrdinalCPlus.Space) fact216 h382
    exact h381
theorem fact218 : T1Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic7 _ _ fact217 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact219 : ¬(TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_hereditarilyParacompactSpace
theorem fact220 : ¬(Finite TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic9 _ _ fact219 (fun _ ↦ «conditional_rule.finite-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic56 _ _ _ _ fact215 fact218 fact220 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact222 : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.compactSpace
theorem fact223 : ParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact224 : ZeroDimensionalSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic18 _ _ _ _ fact223 fact217 fact215 (fun _ _ _ ↦ «conditional_rule.paracompact-t2-scattered-implies-zero-dimensional» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact225 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_weightAtMostContinuum
theorem fact226 : ¬(SecondCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic9 _ _ fact225 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact227 : ¬(IndiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic9 _ _ fact226 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact228 : ¬(PreconnectedSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic30 _ _ _ fact224 fact227 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact229 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
  have h399 : (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) → (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) → (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space := h1
    let : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space := h3
    first
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := h2) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.compact-linearly-orderable-first-countable-implies-hereditarily-paracompact» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space)
  have h398 : ¬(FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := propLogic41 (CompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (TopologyByExample.HereditarilyParacompactSpace TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact222 fact216 fact219 h399
  exact h398
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact230 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  have h400 : (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) → (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) := by
    clear * -
    let X : Type _ := TopologyByExample.ClosedOrdinalCPlus.Space
    intro h1 h2
    first
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := h1) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
    | exact («conditional_rule.linearly-orderable-ccc-implies-first-countable» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) (h2 := h2) : FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space)
  have h397 : ¬(∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := propLogic47 (∀ S : Set (Set TopologyByExample.ClosedOrdinalCPlus.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (FirstCountableTopology TopologyByExample.ClosedOrdinalCPlus.Space) (∃ o : LinearOrder TopologyByExample.ClosedOrdinalCPlus.Space, @OrderTopology TopologyByExample.ClosedOrdinalCPlus.Space _ o.toPreorder) fact216 fact229 h400
  exact h397
theorem fact231 : WeaklyLocallyCompactSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact222 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact232 : RegularSpace TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic19 _ _ _ fact217 fact231 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact233 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic56 _ _ _ _ fact232 fact215 fact220 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact234 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.ClosedOrdinalCPlus.Space) := TopologyByExample.ClosedOrdinalCPlus.not_finiteRank
theorem fact235 : ¬(DiscreteTopology TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic9 _ _ fact234 (fun _ ↦ «conditional_rule.discrete-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact236 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic60 _ _ _ _ fact215 fact218 fact220 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact237 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact219 (fun _ ↦ «conditional_rule.metrizable-implies-hereditarily-paracompact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact238 : ¬(TopologyByExample.RigidSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic60 _ _ _ _ fact215 fact218 fact235 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact239 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic2 _ _ fact230 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact240 : T0Space TopologyByExample.ClosedOrdinalCPlus.Space :=
  propLogic0 _ _ fact215 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact241 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ClosedOrdinalCPlus.Space) :=
  propLogic62 _ _ _ _ fact232 fact215 fact220 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)))
theorem fact242 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact243 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact244 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ fact243 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact245 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact246 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic2 _ _ fact245 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact247 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic56 _ _ _ _ fact242 fact244 fact246 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact248 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic55 _ _ fact247 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact249 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic54 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact250 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact251 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic28 _ _ _ fact243 fact250 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact252 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompactFranklinRajagopalan :=
  propLogic14 _ _ _ fact249 fact251 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact253 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic19 _ _ _ fact243 fact250 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact254 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic56 _ _ _ _ fact253 fact242 fact246 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact255 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic55 _ _ fact254 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact256 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact257 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic7 _ _ fact256 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact258 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact257 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact259 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic7 _ _ fact258 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact260 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic40 _ _ _ fact257 fact245 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact261 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic51 _ _ _ fact259 fact260 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact262 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic53 _ _ fact261 («conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact263 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic60 _ _ _ _ fact242 fact244 fact246 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact264 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic55 _ _ fact263 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact265 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ fact242 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact266 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic15 _ _ _ fact265 fact262 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact267 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact268 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic55 _ _ fact267 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact269 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic9 _ _ fact268 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact270 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact271 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ fact270 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact272 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic0 _ _ fact242 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact273 : T0Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ fact272 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact274 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ fact244 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact275 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic62 _ _ _ _ fact253 fact242 fact246 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact276 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic55 _ _ fact275 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact277 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic39 _ _ _ fact265 fact274 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact278 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
theorem fact279 : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact280 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic7 _ _ fact279 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact281 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
theorem fact282 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic9 _ _ fact281 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact283 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic2 _ _ fact282 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact284 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic56 _ _ _ _ fact278 fact280 fact283 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact285 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
theorem fact286 : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic7 _ _ fact285 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact287 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact286 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact288 : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
theorem fact289 : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact288 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact290 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic77 _ _ _ _ _ fact278 fact287 fact289 fact281 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact291 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact292 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic7 _ _ fact291 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact293 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact292 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact294 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic7 _ _ fact293 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
theorem fact295 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic56 _ _ _ _ fact287 fact278 fact283 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact296 : ¬(DiscreteTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic9 _ _ fact281 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact297 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic40 _ _ _ fact292 fact282 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact298 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic51 _ _ _ fact294 fact297 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h2 := h2))
theorem fact299 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic60 _ _ _ _ fact278 fact280 fact283 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact300 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic15 _ _ _ fact278 fact298 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact301 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic15 _ _ _ fact278 fact296 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact302 : ¬(TopologyByExample.RigidSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic60 _ _ _ _ fact278 fact280 fact296 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact303 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic2 _ _ fact301 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact304 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact305 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic62 _ _ _ _ fact287 fact278 fact283 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact306 : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic39 _ _ _ fact278 fact280 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact307 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact308 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact309 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact310 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ fact309 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact311 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
theorem fact312 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact313 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact307 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact314 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ fact313 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact315 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact316 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact317 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact315 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact318 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact319 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
theorem fact320 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ fact319 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact321 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic23 _ _ _ fact312 fact308 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact322 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic23 _ _ _ fact321 fact311 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact323 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic0 _ _ fact318 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact324 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic7 _ _ fact323 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact325 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact326 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact316 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact327 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic2 _ _ fact326 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact328 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact329 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact330 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic14 _ _ _ fact329 fact203 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact331 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact332 : ¬(DiscreteTopology unitInterval) :=
  propLogic2 _ _ fact331 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact333 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact334 : ¬(Subsingleton unitInterval) :=
  propLogic2 _ _ fact328 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact335 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic41 _ _ _ _ fact168 fact204 fact334 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact336 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ fact167 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact337 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact338 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic76 _ _ _ fact168 fact337 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact339 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact340 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic78 _ _ fact331 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact341 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic2 _ _ fact338 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
theorem fact342 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic2 _ _ fact339 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact343 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic2 _ _ fact342 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
