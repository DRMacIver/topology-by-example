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
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.BernsteinTPDCorkscrew
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableCofinalityTopology
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HalfOpenInterval
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
public import TopologyByExample.Spaces.Telophase
import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.UnitInterval
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
public import TopologyByExample.Theorems.ClopenExamples
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.ConvexLocalArcs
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
public import TopologyByExample.Theorems.Metacompactness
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
public import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PortAdjunction
import TopologyByExample.Theorems.ProdLex
import TopologyByExample.Theorems.PrueferPart01
import TopologyByExample.Theorems.RayExtensions
import TopologyByExample.Theorems.Realcompact
public import TopologyByExample.Theorems.RightOrderTopologies
public import TopologyByExample.Theorems.RightRayArcs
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
import TopologyByExample.Theorems.TwinPoints
import TopologyByExample.Theorems.UltraconnectedMetacompact
import TopologyByExample.Theorems.UniformCone
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UpperMetacompactness
import TopologyByExample.Theorems.WithTopology
import TopologyByExample.Theorems.ZeroSetCompactness
import TopologyByExample.Theorems.ZeroSets
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition0 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h2 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h2
theorem fact1 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h3 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic40 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact3 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact4 : TopologyByExample.BihomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact5 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
theorem fact6 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h13 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h13
  have h14 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h13
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h14
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h13
    let h_infinite := h14
    exact (Infinite.not_finite))
theorem fact7 : ¬(CompactSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact8 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ fact7 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact9 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact10 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact11 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact10 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact12 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact13 : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact12 («conditional_rule.countable-power-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact14 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact15 : TopologyByExample.HomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact16 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic43 _ _ _ _ fact7 («conditional_rule.countable-power-polish-clauses» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h34 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h34
theorem fact18 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h35 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition17
  propLogic44 _ _ _ _ _ fact11 fact13 fact15 fact16 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact19 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact20 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic1 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact21 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ fact20 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact22 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h48 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h48
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h48
    exact (not_countable))
theorem fact23 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic7 _ _ _ fact5 fact22 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact24 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact23 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact25 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ fact24 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic45 _ _ fact25 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact27 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h54 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic46 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic47 _ _ fact19 («conditional_rule.countable-power-discrete» (X := (WithDiscreteTopology ℝ)))
theorem fact29 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact30 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic20 _ _ _ fact29 fact22 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact31 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic41 _ _ fact30 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact32 : ¬(Finite (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact31 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic9 _ _ fact27 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact34 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact35 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic10 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact36 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic14 _ _ fact35 («conditional_rule.countable-power-hfpp-reflects» (X := (WithDiscreteTopology ℝ)))
theorem fact37 : ¬(LocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic48 _ _ _ fact7 («conditional_rule.countable-power-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact38 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic48 _ _ _ fact20 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact39 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact9 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : TopologyByExample.OpenOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact41 : ¬(TopologyByExample.RigidSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h83 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic49 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
theorem fact42 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact43 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact44 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact43 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact45 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact45 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h96 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic18 _ _ _ fact12 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact49 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic3 _ _ fact48 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact50 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact49 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact51 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic42 _ _ fact48 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h107 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic51 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact53 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact54 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact55 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact56 : T0Space ℕ :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact57 : T0Space (ℕ → ℕ) :=
  propLogic42 _ _ fact56 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact58 : ¬(Finite ℕ) :=
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  (by
    let X := ℕ
    let h_infinite := h120
    exact (Infinite.not_finite))
theorem fact59 : ¬(Subsingleton ℕ) :=
  propLogic9 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact60 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic47 _ _ fact59 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact61 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic52 _ _ _ _ fact53 fact57 fact60 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
theorem fact62 : ¬(CompactSpace ℕ) :=
  propLogic1 _ _ _ fact54 fact58 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact63 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic41 _ _ fact62 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact64 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact65 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic3 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact66 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact65 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
theorem fact67 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact68 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact67 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact69 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic42 _ _ fact68 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact70 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact71 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact70 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
theorem fact72 : ¬(Finite (ℕ → ℕ)) :=
  propLogic9 _ _ fact64 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact73 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic53 _ _ _ _ _ fact66 fact69 fact71 fact72 (fun _ _ _ _ ↦ «conditional_rule.zero-dimensional-polish-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
theorem fact75 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic4 _ _ fact74 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
theorem fact76 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact77 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact76 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact78 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact77 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact79 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact78 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
theorem fact81 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic10 _ _ _ fact54 fact59 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact82 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic14 _ _ fact81 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
theorem fact83 : ¬(PreconnectedSpace ℕ) :=
  propLogic1 _ _ _ fact54 fact59 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact84 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic48 _ _ _ fact83 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
theorem fact85 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact86 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact85 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact87 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
theorem fact88 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact64 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact89 : Countable ℕ :=
  have h173 : Countable ℕ := inferInstance
  let : Countable ℕ := h173
  (by
    let X := ℕ
    let h_countable := h173
    exact (inferInstance))
theorem fact90 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact91 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact90 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact92 : T2Space ℕ :=
  propLogic0 _ _ fact85 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact93 : T1Space ℕ :=
  propLogic3 _ _ fact92 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact94 : T1Space (ℕ → ℕ) :=
  propLogic42 _ _ fact93 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact95 : T2Space (ℕ → ℕ) :=
  propLogic42 _ _ fact92 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact96 : TotallySeparatedSpace ℕ :=
  propLogic18 _ _ _ fact70 fact56 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact97 : TotallyDisconnectedSpace ℕ :=
  propLogic3 _ _ fact96 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact98 : TotallyDisconnectedSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact97 («conditional_rule.countable-power-totally-disconnected» (X := (ℕ)))
theorem fact99 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
theorem fact100 : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact101 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic3 _ _ fact100 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact102 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
theorem fact103 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact104 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic9 _ _ fact103 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact105 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic19 _ _ _ _ fact99 fact101 fact104 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact106 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
theorem fact107 : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic3 _ _ fact106 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact108 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact107 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact109 : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
theorem fact110 : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact109 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact111 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic54 _ _ _ _ _ fact99 fact108 fact110 fact102 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact112 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact113 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic3 _ _ fact112 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact114 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic0 _ _ fact113 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact115 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact114 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
theorem fact116 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic19 _ _ _ _ fact108 fact99 fact104 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact117 : ¬(DiscreteTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic4 _ _ fact102 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact118 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic20 _ _ _ fact113 fact103 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact119 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic21 _ _ _ fact115 fact118 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h2 := h2))
theorem fact120 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic22 _ _ _ _ fact99 fact101 fact104 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact121 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ _ fact99 fact119 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact122 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic8 _ _ _ fact99 fact117 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact123 : ¬(TopologyByExample.RigidSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic22 _ _ _ _ fact99 fact101 fact117 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact124 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic9 _ _ fact122 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact125 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic0 _ _ fact99 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact126 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic23 _ _ _ _ fact108 fact99 fact104 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact127 : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic26 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact128 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_abelian
theorem fact129 : TopologyByExample.ArcConnectedSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.arcConnectedSpace_halfOpenInterval
theorem fact130 : ¬(CompactSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HalfOpenInterval.not_compactSpace
theorem fact131 : TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.metrizableSpace
theorem fact132 : SigmaCompactSpace (Set.Ico (0 : ℝ) 1) ∧ WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.sigmaLocallyCompact
theorem fact133 : WeaklyLocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact132 (fun h1 ↦ «conditional_rule.sigma-locally-compact-implies-weakly-locally-compact» (X := (Set.Ico (0 : ℝ) 1)) (h1 := h1))
theorem fact134 : TopologicalSpace.IsCompletelyMetrizableSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ _ fact131 fact133 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact135 : TopologyByExample.PathPreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact129 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact136 : PreconnectedSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact135 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact137 : ¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_countableHomeo
theorem fact138 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
theorem fact139 : ¬(Finite (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact130 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact140 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact137 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact141 : TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_finitelyManyOrbits
theorem fact142 : RegularSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact143 : LocallyCompactSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic2 _ _ _ fact142 fact133 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact144 : ¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic9 _ _ fact128 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact145 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact138 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact146 : T2Space (Set.Ico (0 : ℝ) 1) :=
  propLogic0 _ _ fact131 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact147 : T1Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact146 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact148 : T0Space (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact147 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Set.Ico (0 : ℝ) 1)))
theorem fact149 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1)) := TopologyByExample.HomeoGroups.halfOpenInterval_not_torsion
theorem fact150 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  have h263 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h263
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
theorem fact151 : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact152 : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact153 : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
theorem fact154 : ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact155 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h269 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h264 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic55 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact151 fact152 fact153 fact154 h269
  exact h264
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact156 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h271 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h270 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic3 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact153 h271
  exact h270
theorem fact157 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
theorem fact158 : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact159 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h276 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h274 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact158 h276
  exact h274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact160 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h277 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h273 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic3 (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact159 h277
  exact h273
theorem fact161 : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact162 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h280 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h278 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic12 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact151 fact161 h280
  exact h278
theorem fact163 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  have h283 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h283
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact164 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h284 : (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h281 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic29 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact163 fact154 h284
  exact h281
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact165 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h286 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h285 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic3 (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact158 h286
  exact h285
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h289 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h288 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic3 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact161 h289
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h290 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h287 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic8 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact166 fact154 h290
  exact h287
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact168 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h292 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h291 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic8 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact158 fact155 h292
  exact h291
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact169 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h295 : (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h294 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic9 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact150 h295
  exact h294
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact170 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h296 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h293 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic56 (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact161 fact169 h296
  exact h293
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h298 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h297 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic8 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact153 fact154 h298
  exact h297
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h300 : (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h299 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic57 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact156 fact161 fact164 h300
  exact h299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact173 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h302 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h301 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact166 h302
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact174 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h304 : (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h303 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic9 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact150 h304
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact175 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h307 : (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h306 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic3 (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact152 h307
  exact h306
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact176 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h308 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h305 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic58 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact161 fact175 fact164 h308
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact177 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h310 : (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h309 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic9 (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact171 h310
  exact h309
theorem fact178 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact179 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic0 _ _ fact178 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact180 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact181 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic1 _ _ _ fact179 fact180 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact182 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact183 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact184 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact185 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact186 : PreconnectedSpace ℝ :=
  propLogic3 _ _ fact185 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact187 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition188 : Nonempty ℝ := by
  have h319 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h319
theorem fact189 : ¬(Subsingleton ℝ) :=
  have _h320 : Nonempty ℝ := condition188
  propLogic9 _ _ fact187 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact190 : ¬(Countable ℝ) :=
  propLogic21 _ _ _ fact182 fact189 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact191 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic0 _ _ fact179 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact192 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic8 _ _ _ fact191 fact190 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact193 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact194 : ¬(DiscreteTopology ℝ) :=
  propLogic21 _ _ _ fact186 fact189 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact195 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact196 : ¬(Finite ℝ) :=
  propLogic9 _ _ fact183 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact197 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic4 _ _ fact180 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact198 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic3 _ _ fact191 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact199 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic10 _ _ _ fact178 fact189 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact200 : LocallyCompactSpace ℝ :=
  propLogic26 _ _ _ fact186 fact195 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact201 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact202 : LocallyConnectedSpace ℝ :=
  propLogic3 _ _ fact201 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact203 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic0 _ _ fact184 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact204 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact205 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic3 _ _ fact204 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact206 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact207 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic59 _ _ _ fact195 fact206 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact208 : SecondCountableTopology ℝ :=
  propLogic0 _ _ fact195 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact209 : T2Space ℝ :=
  propLogic0 _ _ fact193 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact210 : T1Space ℝ :=
  propLogic3 _ _ fact209 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact211 : T0Space ℝ :=
  propLogic3 _ _ fact210 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact212 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic9 _ _ fact206 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact213 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic9 _ _ fact212 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact214 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact215 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact216 : PreirreducibleSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.preirreducibleSpace
theorem fact217 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact216 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact218 : ¬(IndiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ fact214 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact219 : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic56 _ _ _ fact217 fact218 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact220 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact221 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact222 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic3 _ _ fact221 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact223 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic3 _ _ fact222 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact224 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ fact215 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact225 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic56 _ _ _ fact221 fact224 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact226 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact227 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem fact228 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ fact227 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact229 : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogic9 _ _ fact228 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact230 : TopologyByExample.StronglyLocallyHomogeneousSpace (Topology.WithUpper ℝ) := TopologyByExample.HomeoGroups.rightOrderReal_slh
theorem fact231 : T0Space (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (inferInstance))
theorem fact232 : ¬(TopologyByExample.CompactOpenHomeoGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_compactOpenHomeoGroup
theorem fact233 : ¬(DiscreteTopology (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact232 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact234 : ¬(TopologyByExample.AbelianHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic52 _ _ _ _ fact230 fact231 fact233 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (Topology.WithUpper ℝ)))
theorem fact235 : TopologyByExample.ArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.arc
theorem fact236 : ¬(CountablyCompactSpace (Topology.WithUpper ℝ)) :=
  have h384 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h384
  have h385 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h384
    exact (inferInstance))
  let : Nonempty ℝ := h385
  have h386 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h386
  have h387 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h388 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h384
    let h_nonempty := h385
    let h_no_bot := h386
    let h_embeds_in_reals := h387
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h384
    let h_nonempty := h385
    let h_no_bot := h386
    let h_embeds_in_reals := h387
    let h_countable_coinitial := h388
    exact (TopologyByExample.RightOrderTopologies.not_countablyCompactSpace h_countable_coinitial))
theorem fact237 : ¬(CompactSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact236 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)))
theorem fact238 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_cdh
theorem fact239 : ¬(TopologicalSpace.IsCompletelyMetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic29 _ _ _ fact230 fact238 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (Topology.WithUpper ℝ)))
theorem fact240 : SecondCountableTopology (Topology.WithUpper ℝ) :=
  have h396 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  (by
    let X := ℝ
    let h_embeds_in_reals := h396
    exact (TopologyByExample.RightOrderTopologies.secondCountableTopology h_embeds_in_reals))
theorem fact241 : TopologyByExample.SigmaLocallyFiniteBase (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact240 (fun _ ↦ «conditional_rule.second-countable-implies-sigma-locally-finite-base» (X := (Topology.WithUpper ℝ)))
theorem fact242 : ¬(TopologyByExample.CountablyMetacompactSpace (Topology.WithUpper ℝ)) :=
  have h400 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h400
  have h401 : Nonempty ℝ := (by
    let X := ℝ
    let h_nontrivial := h400
    exact (inferInstance))
  let : Nonempty ℝ := h401
  have h402 : NoMinOrder ℝ := inferInstance
  let : NoMinOrder ℝ := h402
  have h403 : ∃ f : ℝ → ℝ, StrictMono f := ⟨id, strictMono_id⟩
  have h404 : ∃ s : Set ℝ, s.Countable ∧ ∀ x, ∃ y ∈ s, y ≤ x := (by
    let X := ℝ
    let h_nontrivial := h400
    let h_nonempty := h401
    let h_no_bot := h402
    let h_embeds_in_reals := h403
    exact (by solve_by_elim only [TopologyByExample.RightOrderTopologies.countableCofinal_of_embeds h_embeds_in_reals, TopologyByExample.RightOrderTopologies.countableCoinitial_of_embeds h_embeds_in_reals]))
  (by
    let X := ℝ
    let h_nontrivial := h400
    let h_nonempty := h401
    let h_no_bot := h402
    let h_embeds_in_reals := h403
    let h_countable_coinitial := h404
    exact (TopologyByExample.RightOrderTopologies.not_countablyMetacompact_of_countableCoinitial h_countable_coinitial))
theorem fact243 : ¬(TopologyByExample.CountablyParacompactSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact242 (fun _ ↦ «conditional_rule.countably-paracompact-implies-countably-metacompact» (X := (Topology.WithUpper ℝ)))
theorem fact244 : ¬(RegularSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ _ fact241 fact243 (fun _ _ ↦ «conditional_rule.regular-sigma-locally-finite-base-implies-countably-paracompact» (X := (Topology.WithUpper ℝ)))
theorem fact245 : ¬(CompletelyRegularSpace (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact244 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Topology.WithUpper ℝ)))
theorem fact246 : TopologyByExample.PathPreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.arc-connected-implies-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact247 : PreconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact246 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Topology.WithUpper ℝ)))
theorem fact248 : ¬(Countable (Topology.WithUpper ℝ)) := TopologyByExample.CardinalitySpaceCoverage.rightOrderReals_not_countable
theorem fact249 : TopologyByExample.OpenOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact230 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact250 : TopologyByExample.HomogeneousSpace (Topology.WithUpper ℝ) :=
  propLogic18 _ _ _ fact249 fact247 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Topology.WithUpper ℝ)))
theorem fact251 : ¬(TopologyByExample.CountableHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic8 _ _ _ fact250 fact248 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact252 : ¬(Finite (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact248 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (Topology.WithUpper ℝ)))
theorem fact253 : ¬(TopologyByExample.TorsionHomeomorphismGroup (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_torsion
theorem fact254 : ¬(TopologyByExample.FiniteHomeomorphismGroup (Topology.WithUpper ℝ)) :=
  propLogic4 _ _ fact253 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Topology.WithUpper ℝ)))
theorem fact255 : TopologyByExample.FinitelyManyOrbitsSpace (Topology.WithUpper ℝ) :=
  propLogic3 _ _ fact250 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Topology.WithUpper ℝ)))
theorem fact256 : TopologyByExample.HereditarilyConnectedSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.hereditarilyConnectedSpace))
theorem fact257 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (Topology.WithUpper ℝ)) := TopologyByExample.HomeoGroups.rightOrderReal_not_hfpp
theorem fact258 : PreirreducibleSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-hyperconnected» (X := (Topology.WithUpper ℝ)))
theorem fact259 : TopologyByExample.UltraconnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact256 (fun _ ↦ «conditional_rule.hereditarily-connected-implies-ultraconnected» (X := (Topology.WithUpper ℝ)))
theorem fact260 : ∀ s : Set (Topology.WithUpper ℝ), s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic3 _ _ fact259 (fun _ ↦ «conditional_rule.ultraconnected-implies-limit-point-compact» (X := (Topology.WithUpper ℝ)))
theorem fact261 : TopologyByExample.LocallyArcConnectedSpace (Topology.WithUpper ℝ) := TopologyByExample.RightRayArcs.local_arc
theorem fact262 : LocallyPathConnectedSpace (Topology.WithUpper ℝ) :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.locally-arc-connected-implies-locally-path-connected» (X := (Topology.WithUpper ℝ)))
theorem fact263 : WeaklyLocallyCompactSpace (Topology.WithUpper ℝ) :=
  (by
    let X := ℝ
    exact (TopologyByExample.RightOrderTopologies.weaklyLocallyCompactSpace))
theorem fact264 : ¬(TopologicalSpace.MetrizableSpace (Topology.WithUpper ℝ)) :=
  propLogic7 _ _ _ fact263 fact239 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (Topology.WithUpper ℝ)))
theorem fact265 : ¬(TopologyByExample.RigidSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact232 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Topology.WithUpper ℝ)))
theorem fact266 : ¬(Subsingleton (Topology.WithUpper ℝ)) :=
  have h439 : Nontrivial ℝ := inferInstance
  let : Nontrivial ℝ := h439
  (by
    let X := ℝ
    let h_nontrivial := h439
    exact (TopologyByExample.RightOrderTopologies.not_subsingleton))
theorem fact267 : ¬(T1Space (Topology.WithUpper ℝ)) :=
  propLogic20 _ _ _ fact260 fact236 (fun _ h2 ↦ «conditional_rule.t1-limit-point-compact-implies-countably-compact» (X := (Topology.WithUpper ℝ)) (h2 := h2))
theorem fact268 : ¬(T2Space (Topology.WithUpper ℝ)) :=
  propLogic17 _ _ _ fact258 fact266 (fun _ _ ↦ «conditional_rule.hyperconnected-t2-implies-subsingleton» (X := (Topology.WithUpper ℝ)))
theorem fact269 : ¬(TotallySeparatedSpace (Topology.WithUpper ℝ)) :=
  propLogic9 _ _ fact268 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Topology.WithUpper ℝ)))
theorem fact270 : Finite Prop := inferInstance
theorem fact271 : CompactSpace Prop :=
  propLogic3 _ _ fact270 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Prop)))
theorem fact272 : T0Space Prop := inferInstance
theorem fact273 : ¬(T1Space Prop) := TopologyByExample.Sierpinski.not_t1Space
theorem fact274 : ¬(R0Space Prop) :=
  propLogic31 _ _ _ fact272 fact273 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (Prop)))
theorem fact275 : ¬(RegularSpace Prop) :=
  propLogic9 _ _ fact274 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (Prop)))
theorem fact276 : ¬(CompletelyRegularSpace Prop) :=
  propLogic4 _ _ fact275 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (Prop)))
theorem fact277 : TopologyByExample.PathPreconnectedSpace Prop := TopologyByExample.Sierpinski.pathPreconnectedSpace
theorem fact278 : PreconnectedSpace Prop :=
  propLogic3 _ _ fact277 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (Prop)))
theorem fact279 : ¬(T2Space Prop) :=
  propLogic9 _ _ fact273 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Prop)))
theorem fact280 : ¬(TopologicalSpace.MetrizableSpace Prop) :=
  propLogic4 _ _ fact279 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Prop)))
theorem fact281 : ¬(DiscreteTopology Prop) :=
  propLogic4 _ _ fact280 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Prop)))
theorem fact282 : TopologyByExample.FinitelyManyOrbitsSpace Prop :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (Prop)))
theorem fact283 : ¬(TopologyByExample.OpenOrbitsSpace Prop) :=
  propLogic33 _ _ _ _ fact271 fact272 fact273 (fun _ _ _ ↦ «conditional_rule.compact-t0-open-orbits-implies-t1» (X := (Prop)))
theorem fact284 : TopologyByExample.RigidSpace Prop := TopologyByExample.HomeoGroups.sierpinski_rigid
theorem fact285 : TopologyByExample.ScatteredSpace Prop :=
  propLogic12 _ _ _ fact270 fact272 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (Prop)))
theorem fact286 : SecondCountableTopology Prop :=
  propLogic0 _ _ fact270 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (Prop)))
theorem fact287 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace Prop) :=
  propLogic9 _ _ fact283 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Prop)))
theorem fact288 : ¬(TotallySeparatedSpace Prop) :=
  propLogic9 _ _ fact279 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (Prop)))
theorem fact289 : ¬(TopologyByExample.AbelianHomeomorphismGroup unitInterval) := TopologyByExample.HomeoGroups.unitInterval_not_abelian
theorem fact290 : CompactSpace unitInterval := TopologyByExample.UnitInterval.compactSpace
theorem fact291 : TopologicalSpace.MetrizableSpace unitInterval := TopologyByExample.UnitInterval.metrizableSpace
theorem fact292 : T2Space unitInterval :=
  propLogic0 _ _ fact291 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (unitInterval)))
theorem fact293 : TopologyByExample.CompactOpenHomeoGroup unitInterval :=
  propLogic12 _ _ _ fact290 fact292 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (unitInterval)))
theorem fact294 : TopologyByExample.FixedPointProperty unitInterval := TopologyByExample.PolishSpaces.unitInterval_fixedPointProperty
theorem fact295 : PreconnectedSpace unitInterval :=
  propLogic3 _ _ fact294 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (unitInterval)))
theorem fact296 : ¬(TopologyByExample.CountableDenseHomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_countableDenseHomogeneous
theorem fact297 : TopologyByExample.CWComplexSpace unitInterval := TopologyByExample.CWManifolds.unitInterval_cwComplexSpace
theorem fact298 : ¬(DiscreteTopology unitInterval) :=
  propLogic9 _ _ fact296 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (unitInterval)))
theorem fact299 : TopologyByExample.EmbeddableInRealLine unitInterval := TopologyByExample.PolishSpaces.unitInterval_embeddableInRealLine
theorem fact300 : TopologyByExample.FinitelyManyOrbitsSpace unitInterval := TopologyByExample.HomeoGroups.unitInterval_finitelyManyOrbits
theorem fact301 : T1Space unitInterval :=
  propLogic3 _ _ fact292 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (unitInterval)))
theorem fact302 : ¬(Subsingleton unitInterval) :=
  propLogic9 _ _ fact289 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (unitInterval)))
theorem fact303 : ¬(TopologyByExample.HasIsolatedPoint unitInterval) :=
  propLogic60 _ _ _ _ fact295 fact301 fact302 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (unitInterval)))
theorem fact304 : TopologyByExample.HomeomorphismFixedPointProperty unitInterval :=
  propLogic0 _ _ fact294 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (unitInterval)))
theorem fact305 : ¬(TopologyByExample.HomogeneousSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_homogeneous
theorem fact306 : ¬(TopologyByExample.OpenOrbitsSpace unitInterval) :=
  propLogic16 _ _ _ fact295 fact305 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (unitInterval)))
theorem fact307 : ¬(TopologyByExample.PunctiformSpace unitInterval) := TopologyByExample.PolishSpaces.unitInterval_not_punctiform
theorem fact308 : SecondCountableTopology unitInterval :=
  propLogic0 _ _ fact299 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (unitInterval)))
theorem fact309 : TopologicalSpace.SeparableSpace unitInterval :=
  propLogic61 _ _ fact296 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (unitInterval)) (h1 := h1))
theorem fact310 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace unitInterval) :=
  propLogic9 _ _ fact306 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (unitInterval)))
theorem fact311 : T0Space unitInterval :=
  propLogic3 _ _ fact301 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (unitInterval)))
theorem fact312 : ¬(TotallyDisconnectedSpace unitInterval) :=
  propLogic9 _ _ fact307 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (unitInterval)))
theorem fact313 : ¬(TotallySeparatedSpace unitInterval) :=
  propLogic9 _ _ fact312 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (unitInterval)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared01
