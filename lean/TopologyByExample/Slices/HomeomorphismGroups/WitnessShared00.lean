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
public import TopologyByExample.Spaces.CollapsedBernstein
public import TopologyByExample.Spaces.CountableCofinalityTopology
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.RayExtensionBernsteinCone
public import TopologyByExample.Spaces.RealLine
public import TopologyByExample.Spaces.RealProjectivePlane
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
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
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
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
import TopologyByExample.Theorems.SigmaLocallyFiniteBase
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
public import TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals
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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition0 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h2 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h2
theorem fact1 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h3 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic0 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact2 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
theorem fact3 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact4 : TopologyByExample.BihomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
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
  propLogic2 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact8 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact7 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact9 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact10 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact11 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact10 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact12 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact13 : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact12 («conditional_rule.countable-power-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact14 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact15 : TopologyByExample.HomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact14 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact16 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic5 _ _ _ _ fact7 («conditional_rule.countable-power-polish-clauses» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h34 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h34
theorem fact18 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h35 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition17
  propLogic6 _ _ _ _ _ fact11 fact13 fact15 fact16 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact19 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact20 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact21 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact20 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact22 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h48 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h48
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h48
    exact (not_countable))
theorem fact23 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic8 _ _ _ fact5 fact22 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact24 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact23 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact25 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact24 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic9 _ _ fact25 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact27 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h54 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic10 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic11 _ _ fact19 («conditional_rule.countable-power-discrete» (X := (WithDiscreteTopology ℝ)))
theorem fact29 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact30 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic12 _ _ _ fact29 fact22 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact31 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ fact30 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact32 : ¬(Finite (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ fact31 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic7 _ _ fact27 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact34 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic14 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact35 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic15 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact36 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic16 _ _ fact35 («conditional_rule.countable-power-hfpp-reflects» (X := (WithDiscreteTopology ℝ)))
theorem fact37 : ¬(LocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact7 («conditional_rule.countable-power-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact38 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic17 _ _ _ fact20 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact39 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact9 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : TopologyByExample.OpenOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact41 : ¬(TopologyByExample.RigidSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h83 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic18 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
theorem fact42 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact43 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact29 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact44 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact43 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact45 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact45 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h96 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic20 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic19 _ _ _ fact12 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact49 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic14 _ _ fact48 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact50 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact49 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact51 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic4 _ _ fact48 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h107 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic21 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact53 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
theorem fact54 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact55 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact56 : T0Space ℕ :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact57 : T0Space (ℕ → ℕ) :=
  propLogic4 _ _ fact56 («conditional_rule.countable-power-t0» (X := (ℕ)))
theorem fact58 : ¬(Finite ℕ) :=
  have h120 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h120
  (by
    let X := ℕ
    let h_infinite := h120
    exact (Infinite.not_finite))
theorem fact59 : ¬(Subsingleton ℕ) :=
  propLogic7 _ _ fact58 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact60 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic11 _ _ fact59 («conditional_rule.countable-power-discrete» (X := (ℕ)))
theorem fact61 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic22 _ _ _ _ fact53 fact57 fact60 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
theorem fact62 : ¬(CompactSpace ℕ) :=
  propLogic2 _ _ _ fact54 fact58 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact63 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic3 _ _ fact62 («conditional_rule.countable-power-compact» (X := (ℕ)))
theorem fact64 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
theorem fact65 : ZeroDimensionalSpace ℕ :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact66 : TotallySeparatedSpace ℕ :=
  propLogic19 _ _ _ fact65 fact56 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact67 : TotallySeparatedSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact66 («conditional_rule.countable-power-totally-separated» (X := (ℕ)))
theorem fact68 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact69 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic1 _ _ fact68 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact70 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic1 _ _ fact69 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact71 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
theorem fact72 : ¬(Finite (ℕ → ℕ)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact73 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic23 _ _ _ _ fact67 fact71 fact72 (fun _ _ _ ↦ «conditional_rule.homogeneous-totally-separated-countable-homeo-implies-finite» (X := (ℕ → ℕ)))
theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
theorem fact75 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic13 _ _ fact74 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
theorem fact76 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic14 _ _ fact71 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
theorem fact77 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic15 _ _ _ fact54 fact59 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact78 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic16 _ _ fact77 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
theorem fact79 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact80 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact79 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
theorem fact81 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic14 _ _ fact53 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
theorem fact82 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic7 _ _ fact64 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
theorem fact83 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact84 : SecondCountableTopology ℕ :=
  propLogic1 _ _ fact83 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact85 : SecondCountableTopology (ℕ → ℕ) :=
  propLogic4 _ _ fact84 («conditional_rule.countable-power-second-countable» (X := (ℕ)))
theorem fact86 : Countable ℕ :=
  have h167 : Countable ℕ := inferInstance
  let : Countable ℕ := h167
  (by
    let X := ℕ
    let h_countable := h167
    exact (inferInstance))
theorem fact87 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact88 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact87 («conditional_rule.countable-power-separable» (X := (ℕ)))
theorem fact89 : T2Space ℕ :=
  propLogic1 _ _ fact79 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact90 : T1Space ℕ :=
  propLogic14 _ _ fact89 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact91 : T1Space (ℕ → ℕ) :=
  propLogic4 _ _ fact90 («conditional_rule.countable-power-t1» (X := (ℕ)))
theorem fact92 : T2Space (ℕ → ℕ) :=
  propLogic4 _ _ fact89 («conditional_rule.countable-power-t2» (X := (ℕ)))
theorem fact93 : TopologyByExample.ScatteredSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instScatteredSpace
theorem fact94 : T2Space TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instT2Space
theorem fact95 : T1Space TopologyByExample.FranklinRajagopalan :=
  propLogic14 _ _ fact94 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact96 : ¬(CompactSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_compactSpace
theorem fact97 : ¬(Finite TopologyByExample.FranklinRajagopalan) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact98 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ _ fact93 fact95 fact97 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact99 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact98 («conditional_rule.one-point-compactification-abelian-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact100 : CompactSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic26 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact101 : WeaklyLocallyCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instWeaklyLocallyCompactSpace
theorem fact102 : T2Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic27 _ _ _ fact94 fact101 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact103 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CompactFranklinRajagopalan :=
  propLogic28 _ _ _ fact100 fact102 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact104 : RegularSpace TopologyByExample.FranklinRajagopalan :=
  propLogic29 _ _ _ fact94 fact101 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact105 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic24 _ _ _ _ fact104 fact93 fact97 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact106 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact105 («conditional_rule.one-point-compactification-countable-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact107 : SeqCompactSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeqCompactSpace
theorem fact108 : CountablyCompactSpace TopologyByExample.FranklinRajagopalan :=
  propLogic14 _ _ fact107 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact109 : ∀ s : Set TopologyByExample.FranklinRajagopalan, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact108 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact110 : ∀ s : Set TopologyByExample.FranklinRajagopalan, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic14 _ _ fact109 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.FranklinRajagopalan)) (h1 := h1))
theorem fact111 : ¬(LindelofSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic12 _ _ _ fact108 fact96 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact112 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.FranklinRajagopalan) :=
  propLogic30 _ _ _ fact110 fact111 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.FranklinRajagopalan)) (h2 := h2))
theorem fact113 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic31 _ _ fact112 («conditional_rule.one-point-compactification-finite-cantor-bendixson-rank» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact114 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic32 _ _ _ _ fact93 fact95 fact97 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact115 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact114 («conditional_rule.one-point-compactification-finite-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact116 : TopologyByExample.ScatteredSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ fact93 («conditional_rule.one-point-compactification-scattered» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact117 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic34 _ _ _ fact116 fact113 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact118 : ¬(PerfectlyNormalSpace TopologyByExample.FranklinRajagopalan) := TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace
theorem fact119 : ¬(PerfectlyNormalSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact118 («conditional_rule.one-point-compactification-perfectly-normal» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact120 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic13 _ _ fact119 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact121 : TopologicalSpace.SeparableSpace TopologyByExample.FranklinRajagopalan := TopologyByExample.FranklinRajagopalan.instSeparableSpace
theorem fact122 : TopologicalSpace.SeparableSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ fact121 («conditional_rule.one-point-compactification-separable» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact123 : T0Space TopologyByExample.FranklinRajagopalan :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact124 : T0Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ fact123 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact125 : T1Space TopologyByExample.CompactFranklinRajagopalan :=
  propLogic33 _ _ fact95 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact126 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FranklinRajagopalan) :=
  propLogic35 _ _ _ _ fact104 fact93 fact97 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact127 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.CompactFranklinRajagopalan) :=
  propLogic25 _ _ fact126 («conditional_rule.one-point-compactification-torsion-homeomorphism-group» (X := (TopologyByExample.FranklinRajagopalan)))
theorem fact128 : TotallyDisconnectedSpace TopologyByExample.CompactFranklinRajagopalan :=
  propLogic36 _ _ _ fact116 fact125 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.CompactFranklinRajagopalan)))
theorem fact129 : TopologyByExample.ScatteredSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.scatteredSpace
theorem fact130 : T2Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact131 : T1Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic14 _ _ fact130 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact132 : ¬(WeaklyLocallyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) := TopologyByExample.OpenProblemFrontierSpaces.countableCofinalityOrdinals_not_wlc
theorem fact133 : ¬(CompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic13 _ _ fact132 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact134 : ¬(Finite TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic7 _ _ fact133 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact135 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic24 _ _ _ _ fact129 fact131 fact134 (fun _ _ _ ↦ «conditional_rule.scattered-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact136 : ZeroDimensionalSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.countableCofinality_zeroDimensional
theorem fact137 : CompletelyRegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic14 _ _ fact136 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact138 : RegularSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact139 : FirstCountableTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := TopologyByExample.OpenProblems.Solutions.CountableCofinalityOrdinals.firstCountableTopology
theorem fact140 : FrechetUrysohnSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact139 (fun _ ↦ «conditional_rule.first-countable-implies-frechet-urysohn» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact141 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic37 _ _ _ _ _ fact129 fact138 fact140 fact132 (fun _ _ _ _ ↦ «conditional_rule.scattered-regular-frechet-urysohn-compact-open-homeo-group-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact142 : SeqCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace := inferInstance
theorem fact143 : CountablyCompactSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic14 _ _ fact142 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact144 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
  propLogic1 _ _ fact143 (fun _ ↦ «conditional_rule.countably-compact-implies-limit-point-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact145 : ∀ s : Set TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  propLogic14 _ _ fact144 (fun h1 ↦ «conditional_rule.limit-point-compact-implies-countable-extent» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h1 := h1))
theorem fact146 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic24 _ _ _ _ fact138 fact129 fact134 (fun _ _ _ ↦ «conditional_rule.regular-scattered-countable-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact147 : ¬(DiscreteTopology TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic13 _ _ fact132 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact148 : ¬(LindelofSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic12 _ _ _ fact143 fact133 (fun _ _ ↦ «conditional_rule.lindelof-countably-compact-implies-compact» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact149 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic30 _ _ _ fact145 fact148 (fun _ h2 ↦ «conditional_rule.finite-cantor-bendixson-rank-countable-extent-implies-lindelof» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)) (h2 := h2))
theorem fact150 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic32 _ _ _ _ fact129 fact131 fact134 (fun _ _ _ ↦ «conditional_rule.scattered-t1-finite-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact151 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic34 _ _ _ fact129 fact149 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact152 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic34 _ _ _ fact129 fact147 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact153 : ¬(TopologyByExample.RigidSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic32 _ _ _ _ fact129 fact131 fact147 (fun _ _ _ ↦ «conditional_rule.scattered-t1-rigid-implies-discrete» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact154 : T0Space TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic1 _ _ fact129 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact155 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace) :=
  propLogic35 _ _ _ _ fact138 fact129 fact134 (fun _ _ _ ↦ «conditional_rule.regular-scattered-torsion-homeo-implies-finite» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact156 : TotallyDisconnectedSpace TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace :=
  propLogic36 _ _ _ fact129 fact131 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (TopologyByExample.OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace)))
theorem fact157 : TopologyByExample.RigidSpace Unit := TopologyByExample.PolishSpaces.rigid_of_subsingleton
theorem fact158 : TopologyByExample.AbelianHomeomorphismGroup Unit :=
  propLogic14 _ _ fact157 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Unit)))
theorem fact159 : TopologyByExample.FixedPointProperty Unit := TopologyByExample.PolishSpaces.fixedPointProperty_of_unique
theorem fact160 : TopologyByExample.EmbeddableInRealLine Unit := TopologyByExample.PolishSpaces.embeddableInRealLine_of_subsingleton
theorem fact161 : CompactSpace Unit :=
  propLogic38 _ _ _ fact159 fact160 (fun _ _ ↦ «conditional_rule.fixed-point-property-embeddable-in-real-line-implies-compact» (X := (Unit)))
theorem fact162 : TopologyByExample.CompactOpenHomeoGroup Unit :=
  propLogic14 _ _ fact157 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Unit)))
theorem fact163 : Subsingleton Unit := inferInstance
theorem fact164 : DiscreteTopology Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Unit)))
theorem fact165 : TopologyByExample.CountableDenseHomogeneousSpace Unit :=
  propLogic14 _ _ fact164 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Unit)))
theorem fact166 : TopologyByExample.CountableHomeomorphismGroup Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Unit)))
theorem fact167 : TopologyByExample.CWComplexSpace Unit := TopologyByExample.CWManifolds.unit_cwComplexSpace
theorem fact168 : Finite Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
theorem fact169 : TopologyByExample.FiniteHomeomorphismGroup Unit :=
  propLogic14 _ _ fact157 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Unit)))
theorem fact170 : TopologyByExample.FinitelyManyOrbitsSpace Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-finitely-many-orbits» (X := (Unit)))
theorem fact171 : TopologyByExample.HomeomorphismFixedPointProperty Unit :=
  propLogic1 _ _ fact159 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (Unit)))
theorem fact172 : LocallyConnectedSpace Unit :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Unit)))
theorem fact173 : TopologicalSpace.MetrizableSpace Unit :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-metrizable» (X := (Unit)))
theorem fact174 : TopologyByExample.OpenOrbitsSpace Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-open-orbits» (X := (Unit)))
theorem fact175 : TopologyByExample.PunctiformSpace Unit :=
  propLogic39 _ _ _ fact160 fact157 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (Unit)) (h2 := h2))
theorem fact176 : SecondCountableTopology Unit :=
  propLogic1 _ _ fact160 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Unit)))
theorem fact177 : TopologicalSpace.SeparableSpace Unit :=
  propLogic1 _ _ fact176 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Unit)))
theorem fact178 : TopologyByExample.StronglyLocallyHomogeneousSpace Unit :=
  propLogic14 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Unit)))
theorem fact179 : T0Space Unit :=
  propLogic1 _ _ fact157 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Unit)))
theorem fact180 : T2Space Unit :=
  propLogic1 _ _ fact167 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Unit)))
theorem fact181 : T1Space Unit :=
  propLogic14 _ _ fact180 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Unit)))
theorem fact182 : TopologyByExample.TorsionHomeomorphismGroup Unit :=
  propLogic1 _ _ fact163 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Unit)))
theorem fact183 : TotallyDisconnectedSpace Unit :=
  propLogic36 _ _ _ fact161 fact175 (fun _ _ ↦ «conditional_rule.compact-punctiform-implies-totally-disconnected» (X := (Unit)))
theorem fact184 : TopologyByExample.RigidSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.rigidSpace
theorem fact185 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact184 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact186 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.isCompletelyMetrizableSpace
theorem fact187 : BaireSpace TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact186 (fun _ ↦ «conditional_rule.completely-metrizable-implies-baire» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact188 : ¬(CompactSpace TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_compactSpace
theorem fact189 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact184 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact190 : ContractibleSpace TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.contractibleSpace
theorem fact191 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact190 (fun _ ↦ «conditional_rule.contractible-implies-path-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact192 : PreconnectedSpace TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact191 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact193 : T2Space TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.t2Space
theorem fact194 : T1Space TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact193 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact195 : ¬(Finite TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact188 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact196 : ¬(Countable TopologyByExample.OpenRigidDendrite) :=
  propLogic40 _ _ _ _ _ fact187 fact194 fact185 fact195 (fun _ _ _ _ ↦ «conditional_rule.countable-baire-t1-abelian-homeo-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact197 : SecondCountableTopology TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.secondCountableTopology
theorem fact198 : TopologicalSpace.SeparableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact197 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact199 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition200 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h344 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h344
theorem fact201 : ¬(Subsingleton TopologyByExample.OpenRigidDendrite) :=
  have _h345 : Nonempty TopologyByExample.OpenRigidDendrite := condition200
  propLogic7 _ _ fact199 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact202 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic41 _ _ _ _ fact184 fact198 fact201 (fun _ _ _ ↦ «conditional_rule.cdh-rigid-separable-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact203 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact184 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact204 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ fact203 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact205 : ¬(TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := TopologyByExample.OpenRigidDendrite.not_embeddableInRealLine
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact206 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := by
  have h354 : (SecondCountableTopology TopologyByExample.OpenRigidDendrite) → (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) → (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) := by
    clear * -
    let X : Type _ := TopologyByExample.OpenRigidDendrite
    intro h1 h2
    let : SecondCountableTopology TopologyByExample.OpenRigidDendrite := h1
    first
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := h2) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
    | exact («conditional_rule.second-countable-linearly-orderable-implies-embeddable-in-real-line» (X := X) (h2 := ⟨inferInstance, h2.choose_spec⟩) : TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite)
  have h353 : ¬(∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) := propLogic34 (TopologyByExample.EmbeddableInRealLine TopologyByExample.OpenRigidDendrite) (∃ o : LinearOrder TopologyByExample.OpenRigidDendrite, @OrderTopology TopologyByExample.OpenRigidDendrite _ o.toPreorder) (SecondCountableTopology TopologyByExample.OpenRigidDendrite) fact197 fact205 h354
  exact h353
theorem fact207 : ¬(DiscreteTopology TopologyByExample.OpenRigidDendrite) :=
  propLogic13 _ _ fact206 (fun _ ↦ «conditional_rule.discrete-implies-linearly-orderable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact208 : ¬(TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic42 _ _ _ fact203 fact195 (fun _ _ ↦ «conditional_rule.finite-homeo-finitely-many-orbits-implies-finite» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact209 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.OpenRigidDendrite) :=
  propLogic43 _ _ _ _ fact192 fact194 fact201 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact210 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.OpenRigidDendrite :=
  propLogic44 _ _ _ fact184 fact201 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)) (h2 := h2))
theorem fact211 : TopologicalSpace.MetrizableSpace TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact186 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact212 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic45 _ _ _ fact184 fact201 (fun _ _ ↦ «conditional_rule.open-orbits-rigid-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact213 : T0Space TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact184 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact214 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact215 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic46 _ _ _ fact191 fact201 (fun _ _ ↦ «conditional_rule.totally-path-disconnected-path-connected-implies-subsingleton» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact216 : ¬(TotallyDisconnectedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic13 _ _ fact215 (fun _ ↦ «conditional_rule.totally-disconnected-implies-totally-path-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact217 : ¬(TotallySeparatedSpace TopologyByExample.OpenRigidDendrite) :=
  propLogic7 _ _ fact216 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.OpenRigidDendrite)))
theorem fact218 : TopologyByExample.AdmitsTopologicalGroupStructure ℝ := TopologyByExample.PolishSpaces.realLine_admitsTopologicalGroupStructure
theorem fact219 : TopologyByExample.BihomogeneousSpace ℝ :=
  propLogic1 _ _ fact218 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℝ)))
theorem fact220 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℝ) := TopologyByExample.HomeoGroups.real_not_torsion
theorem fact221 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℝ) :=
  propLogic2 _ _ _ fact219 fact220 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact222 : TopologyByExample.ArcConnectedSpace ℝ := TopologyByExample.arcConnectedSpace_of_real_vector_space
theorem fact223 : ¬(CompactSpace ℝ) := TopologyByExample.RealLine.not_compactSpace
theorem fact224 : TopologyByExample.CompactOpenHomeoGroup ℝ := TopologyByExample.HomeoGroups.real_compactOpenHomeoGroup
theorem fact225 : TopologicalSpace.IsCompletelyMetrizableSpace ℝ := TopologyByExample.RealLine.isCompletelyMetrizableSpace
theorem fact226 : TopologyByExample.PathPreconnectedSpace ℝ := TopologyByExample.RealLine.pathPreconnectedSpace
theorem fact227 : PreconnectedSpace ℝ :=
  propLogic14 _ _ fact226 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (ℝ)))
theorem fact228 : ¬(TopologyByExample.FixedPointProperty ℝ) := TopologyByExample.PolishSpaces.realLine_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition229 : Nonempty ℝ := by
  have h384 : Nonempty ℝ := TopologyByExample.RealLine.nonempty
  exact h384
theorem fact230 : ¬(Subsingleton ℝ) :=
  have _h385 : Nonempty ℝ := condition229
  propLogic7 _ _ fact228 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (ℝ)))
theorem fact231 : ¬(Countable ℝ) :=
  propLogic30 _ _ _ fact222 fact230 (fun _ _ ↦ «conditional_rule.countable-arc-connected-implies-subsingleton» (X := (ℝ)))
theorem fact232 : TopologyByExample.HomogeneousSpace ℝ :=
  propLogic1 _ _ fact219 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℝ)))
theorem fact233 : ¬(TopologyByExample.CountableHomeomorphismGroup ℝ) :=
  propLogic34 _ _ _ fact232 fact231 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℝ)))
theorem fact234 : TopologyByExample.CWComplexSpace ℝ := TopologyByExample.CWManifolds.realLine_cwComplexSpace
theorem fact235 : ¬(DiscreteTopology ℝ) :=
  propLogic30 _ _ _ fact227 fact230 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℝ)))
theorem fact236 : TopologyByExample.EmbeddableInRealLine ℝ := TopologyByExample.PolishSpaces.realLine_embeddableInRealLine
theorem fact237 : ¬(Finite ℝ) :=
  propLogic7 _ _ fact223 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (ℝ)))
theorem fact238 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℝ) :=
  propLogic13 _ _ fact220 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℝ)))
theorem fact239 : TopologyByExample.FinitelyManyOrbitsSpace ℝ :=
  propLogic14 _ _ fact232 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℝ)))
theorem fact240 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℝ) :=
  propLogic15 _ _ _ fact218 fact230 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℝ)))
theorem fact241 : LocallyCompactSpace ℝ :=
  propLogic36 _ _ _ fact227 fact236 (fun _ _ ↦ «conditional_rule.connected-embeddable-in-real-line-implies-locally-compact» (X := (ℝ)))
theorem fact242 : LocallyPathConnectedSpace ℝ := TopologyByExample.RealLine.locallyPathConnectedSpace
theorem fact243 : LocallyConnectedSpace ℝ :=
  propLogic14 _ _ fact242 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (ℝ)))
theorem fact244 : TopologicalSpace.MetrizableSpace ℝ :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.completely-metrizable-implies-metrizable» (X := (ℝ)))
theorem fact245 : TopologyByExample.StronglyLocallyHomogeneousSpace ℝ := TopologyByExample.HomeoGroups.real_slh
theorem fact246 : TopologyByExample.OpenOrbitsSpace ℝ :=
  propLogic14 _ _ fact245 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℝ)))
theorem fact247 : ¬(TopologyByExample.PunctiformSpace ℝ) := TopologyByExample.PolishSpaces.realLine_not_punctiform
theorem fact248 : ¬(TopologyByExample.RigidSpace ℝ) :=
  propLogic47 _ _ _ fact236 fact247 (fun _ h2 ↦ «conditional_rule.embeddable-in-real-line-not-punctiform-implies-not-rigid» (X := (ℝ)) (h2 := h2))
theorem fact249 : SecondCountableTopology ℝ :=
  propLogic1 _ _ fact236 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℝ)))
theorem fact250 : TopologicalSpace.SeparableSpace ℝ :=
  propLogic1 _ _ fact249 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (ℝ)))
theorem fact251 : T2Space ℝ :=
  propLogic1 _ _ fact234 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (ℝ)))
theorem fact252 : T1Space ℝ :=
  propLogic14 _ _ fact251 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℝ)))
theorem fact253 : T0Space ℝ :=
  propLogic14 _ _ fact252 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℝ)))
theorem fact254 : ¬(TotallyDisconnectedSpace ℝ) :=
  propLogic7 _ _ fact247 (fun _ ↦ «conditional_rule.totally-disconnected-implies-punctiform» (X := (ℝ)))
theorem fact255 : ¬(TotallySeparatedSpace ℝ) :=
  propLogic7 _ _ fact254 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℝ)))
theorem fact256 : TopologyByExample.BihomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_bihomogeneous
theorem fact257 : CompactSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.compactSpace
theorem fact258 : TopologyByExample.PathPreconnectedSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.pathPreconnectedSpace
theorem fact259 : PreconnectedSpace TopologyByExample.RealProjectivePlane :=
  propLogic14 _ _ fact258 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact260 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_countableDenseHomogeneous
theorem fact261 : TopologyByExample.CWComplexSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_cwComplexSpace
theorem fact262 : TopologyByExample.HomogeneousSpace TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact256 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact263 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic14 _ _ fact262 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact264 : TopologyByExample.FixedPointProperty TopologyByExample.RealProjectivePlane := TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
theorem fact265 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.RealProjectivePlane) := TopologyByExample.PolishSpaces.realProjectivePlane_not_hasCountableDispersionSet
theorem fact266 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact267 : TopologicalSpace.MetrizableSpace TopologyByExample.RealProjectivePlane := TopologyByExample.RealProjectivePlane.metrizableSpace
theorem fact268 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.RealProjectivePlane := TopologyByExample.CWManifolds.realProjectivePlane_stronglyLocallyHomogeneous
theorem fact269 : TopologyByExample.OpenOrbitsSpace TopologyByExample.RealProjectivePlane :=
  propLogic14 _ _ fact268 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact270 : TopologicalSpace.SeparableSpace TopologyByExample.RealProjectivePlane :=
  propLogic48 _ _ _ fact261 fact257 (fun _ _ ↦ «conditional_rule.cw-complex-compact-implies-separable» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact271 : T0Space TopologyByExample.RealProjectivePlane :=
  propLogic48 _ _ _ fact270 fact260 (fun _ _ ↦ «conditional_rule.separable-cdh-implies-t0» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact272 : T2Space TopologyByExample.RealProjectivePlane :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact273 : T1Space TopologyByExample.RealProjectivePlane :=
  propLogic14 _ _ fact272 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact274 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.RealProjectivePlane) := TopologyByExample.HomeoGroups.realProjectivePlane_not_torsion
theorem fact275 : ¬(TotallyDisconnectedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact265 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact276 : ¬(TotallySeparatedSpace TopologyByExample.RealProjectivePlane) :=
  propLogic7 _ _ fact275 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.RealProjectivePlane)))
theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_abelian
theorem fact278 : Finite TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.finite
theorem fact279 : CompactSpace TopologyByExample.SierpinskiCube :=
  propLogic14 _ _ fact278 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.SierpinskiCube)))
theorem fact280 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SierpinskiCube :=
  propLogic14 _ _ fact278 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact281 : T0Space TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.t0Space
theorem fact282 : ¬(T1Space TopologyByExample.SierpinskiCube) := TopologyByExample.SierpinskiCube.not_t1Space
theorem fact283 : ¬(R0Space TopologyByExample.SierpinskiCube) :=
  propLogic45 _ _ _ fact281 fact282 (fun _ _ ↦ «conditional_rule.r0-t0-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact284 : ¬(RegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact283 (fun _ ↦ «conditional_rule.regular-implies-r0» (X := (TopologyByExample.SierpinskiCube)))
theorem fact285 : ¬(CompletelyRegularSpace TopologyByExample.SierpinskiCube) :=
  propLogic13 _ _ fact284 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.SierpinskiCube)))
theorem fact286 : PreconnectedSpace TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.preconnectedSpace
theorem fact287 : Countable TopologyByExample.SierpinskiCube :=
  propLogic14 _ _ fact278 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact288 : ¬(Subsingleton TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact277 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.SierpinskiCube)))
theorem fact289 : ¬(DiscreteTopology TopologyByExample.SierpinskiCube) :=
  propLogic30 _ _ _ fact286 fact288 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.SierpinskiCube)))
theorem fact290 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.SierpinskiCube) :=
  propLogic49 _ _ _ fact287 fact289 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.SierpinskiCube)) (h2 := h2))
theorem fact291 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SierpinskiCube := TopologyByExample.SierpinskiCube.hfpp
theorem fact292 : SecondCountableTopology TopologyByExample.SierpinskiCube :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.SierpinskiCube)))
theorem fact293 : ¬(T2Space TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact282 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SierpinskiCube)))
theorem fact294 : ¬(TotallySeparatedSpace TopologyByExample.SierpinskiCube) :=
  propLogic7 _ _ fact293 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.SierpinskiCube)))
theorem fact295 : TopologicalSpace.MetrizableSpace (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ fact211 fact211 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact296 : SecondCountableTopology (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ fact197 fact197 («conditional_rule.sum-second-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact297 : T0Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ fact213 fact213 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact298 : T1Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ fact194 fact194 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
theorem fact299 : T2Space (TopologyByExample.OpenRigidDendrite ⊕ TopologyByExample.OpenRigidDendrite) :=
  propLogic50 _ _ fact193 fact193 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.OpenRigidDendrite)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared00
