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
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
import TopologyByExample.Spaces.IncidenceActions
public import TopologyByExample.Spaces.IncidenceExamples
import TopologyByExample.Spaces.IncidenceTopology
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.Rationals
public import TopologyByExample.Spaces.RealLayeredSpace
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
import TopologyByExample.Spaces.ThomasPlank
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CountableEndomorphisms
import TopologyByExample.Theorems.DenseFilterExpansion
import TopologyByExample.Theorems.DiamondScatteredQuotient
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DiscreteCompactExtension
import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
import TopologyByExample.Theorems.DiscreteNaturalsPower
public import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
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
public import TopologyByExample.Theorems.ParaDirected
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic2
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesPseudoArc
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
public import TopologyByExample.Theorems.UniqueSequentialLimits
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
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition0 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h2 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h2
theorem fact1 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h3 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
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
  propLogic13 _ _ _ fact5 fact6 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact8 : ¬(CompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact7 («conditional_rule.countable-power-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact9 : TopologicalSpace.MetrizableSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact10 : T2Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact9 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact11 : T2Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact10 («conditional_rule.countable-power-t2» (X := (WithDiscreteTopology ℝ)))
theorem fact12 : ZeroDimensionalSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact13 : ZeroDimensionalSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact12 («conditional_rule.countable-power-zero-dimensional» (X := (WithDiscreteTopology ℝ)))
theorem fact14 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact15 : TopologyByExample.HomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact14 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (WithDiscreteTopology ℝ)))
theorem fact16 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic51 _ _ _ _ fact7 («conditional_rule.countable-power-polish-clauses» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition17 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h34 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h34
theorem fact18 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h35 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition17
  propLogic52 _ _ _ _ _ fact11 fact13 fact15 fact16 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact19 : ¬(Subsingleton (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (WithDiscreteTopology ℝ)))
theorem fact20 : ¬(PreconnectedSpace (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact21 : ¬(PreconnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact20 («conditional_rule.countable-power-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact22 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h48 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h48
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h48
    exact (not_countable))
theorem fact23 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic17 _ _ _ fact5 fact22 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact24 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact23 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
theorem fact25 : ¬(TopologicalSpace.SeparableSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact24 («conditional_rule.countable-power-separable» (X := (WithDiscreteTopology ℝ)))
theorem fact26 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic53 _ _ fact25 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (h1 := h1))
theorem fact27 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h54 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic54 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact28 : ¬(DiscreteTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic34 _ _ fact19 («conditional_rule.countable-power-discrete» (X := (WithDiscreteTopology ℝ)))
theorem fact29 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
theorem fact30 : ¬(SecondCountableTopology (WithDiscreteTopology ℝ)) :=
  propLogic23 _ _ _ fact29 fact22 (fun _ _ ↦ «conditional_rule.scattered-second-countable-implies-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact31 : ¬(SecondCountableTopology (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic35 _ _ fact30 («conditional_rule.countable-power-second-countable» (X := (WithDiscreteTopology ℝ)))
theorem fact32 : ¬(Finite (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact31 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact27 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact34 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact35 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (WithDiscreteTopology ℝ)) :=
  propLogic18 _ _ _ fact5 fact19 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (WithDiscreteTopology ℝ)))
theorem fact36 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic24 _ _ fact35 («conditional_rule.countable-power-hfpp-reflects» (X := (WithDiscreteTopology ℝ)))
theorem fact37 : ¬(LocallyCompactSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic37 _ _ _ fact7 («conditional_rule.countable-power-locally-compact» (X := (WithDiscreteTopology ℝ)))
theorem fact38 : ¬(LocallyConnectedSpace (ℕ → WithDiscreteTopology ℝ)) :=
  propLogic37 _ _ _ fact20 («conditional_rule.countable-power-locally-connected» (X := (WithDiscreteTopology ℝ)))
theorem fact39 : TopologicalSpace.MetrizableSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact9 («conditional_rule.countable-power-metrizable» (X := (WithDiscreteTopology ℝ)))
theorem fact40 : TopologyByExample.OpenOrbitsSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact15 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact41 : ¬(TopologyByExample.RigidSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h83 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic55 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
theorem fact42 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact13 fact40 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)))
theorem fact43 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact29 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact44 : T0Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact43 («conditional_rule.countable-power-t0» (X := (WithDiscreteTopology ℝ)))
theorem fact45 : T1Space (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact10 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact46 : T1Space (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact45 («conditional_rule.countable-power-t1» (X := (WithDiscreteTopology ℝ)))
theorem fact47 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → WithDiscreteTopology ℝ)) :=
  have _h96 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic56 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact48 : TotallySeparatedSpace (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ _ fact12 fact43 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact49 : TotallyDisconnectedSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact48 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact50 : TotallyDisconnectedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact49 («conditional_rule.countable-power-totally-disconnected» (X := (WithDiscreteTopology ℝ)))
theorem fact51 : TotallySeparatedSpace (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact48 («conditional_rule.countable-power-totally-separated» (X := (WithDiscreteTopology ℝ)))
theorem fact52 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → WithDiscreteTopology ℝ)) :=
  have _h107 : Nontrivial (WithDiscreteTopology ℝ) := condition0
  propLogic57 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (WithDiscreteTopology ℝ)))
theorem fact53 : CompactSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.compactSpace
theorem fact54 : T2Space TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.t2Space
theorem fact55 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact56 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact57 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact56 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact58 : TopologyByExample.HasNontrivialConvergentSequence TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.hasNontrivialConvergentSequence
theorem fact59 : ¬(Finite TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic58 _ _ fact58 (fun _ ↦ «conditional_rule.finite-implies-not-has-nontrivial-convergent-sequence» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact60 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic59 _ _ _ _ _ fact53 fact54 fact57 fact59 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact61 : ¬(PreconnectedSpace TopologyByExample.CantorCubeContinuum.Space) := TopologyByExample.CantorCubeContinuum.not_preconnectedSpace
theorem fact62 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact61 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact63 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.containsBetaNat
theorem fact64 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic60 _ _ fact63 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact65 : ZeroDimensionalSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.zeroDimensionalSpace
theorem fact66 : CompletelyRegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact65 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact67 : ¬(SeqCompactSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic61 _ _ _ fact63 fact54 (fun _ _ ↦ «conditional_rule.contains-beta-nat-t2-implies-not-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact68 : ¬(Countable TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic18 _ _ _ fact53 fact67 (fun _ _ ↦ «conditional_rule.compact-countable-implies-sequentially-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact69 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact57 fact68 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact70 : ¬(DiscreteTopology TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic29 _ _ _ fact53 fact59 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic10 _ _ _ fact57 fact59 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact72 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact57 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact73 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic62 _ _ _ _ fact53 fact57 fact61 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact74 : RegularSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact66 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact75 : WeaklyLocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact53 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact76 : LocallyCompactSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic14 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact77 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact64 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact78 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic2 _ _ fact77 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact79 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact80 : ¬(Subsingleton TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact81 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeContinuum.Space) :=
  propLogic18 _ _ _ fact57 fact80 (fun _ _ ↦ «conditional_rule.homogeneous-rigid-implies-subsingleton» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact82 : TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeContinuum.Space := TopologyByExample.CantorCubeContinuum.separableSpace
theorem fact83 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeContinuum.Space :=
  propLogic7 _ _ _ fact65 fact79 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact84 : T1Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact54 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact85 : T0Space TopologyByExample.CantorCubeContinuum.Space :=
  propLogic1 _ _ fact84 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeContinuum.Space)))
theorem fact86 : TopologyByExample.DyadicSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.dyadicSpace
theorem fact87 : CompactSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.dyadic-implies-compact» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact88 : T2Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact86 (fun _ ↦ «conditional_rule.dyadic-implies-t2» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact89 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.boolPower_admitsTopologicalGroupStructure
theorem fact90 : TopologyByExample.BihomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact91 : TopologyByExample.HomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact90 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact92 : ¬(TopologyByExample.WeightAtMostContinuum TopologyByExample.CantorCubeTwoToC.Space) := TopologyByExample.CantorCubeTwoToC.not_weightAtMostContinuum
theorem fact93 : ¬(SecondCountableTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.second-countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact94 : ¬(Finite TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact95 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic59 _ _ _ _ _ fact87 fact88 fact91 fact94 (fun _ _ _ _ ↦ «conditional_rule.compact-t2-homogeneous-abelian-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact96 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic9 _ _ _ fact87 fact88 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact97 : TopologyByExample.ContainsBetaNat TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.containsBetaNat
theorem fact98 : ¬(CompletelyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic60 _ _ fact97 (fun _ ↦ «conditional_rule.contains-beta-nat-implies-not-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact99 : ZeroDimensionalSpace TopologyByExample.CantorCubeTwoToC.Space := TopologyByExample.CantorCubeTwoToC.zeroDimensionalSpace
theorem fact100 : CompletelyRegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact99 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact101 : ¬(IndiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact93 (fun _ ↦ «conditional_rule.indiscrete-implies-second-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact102 : ¬(PreconnectedSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic3 _ _ _ fact99 fact101 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact103 : ¬(Countable TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.countable-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact104 : ∀ S : Set (Set TopologyByExample.CantorCubeTwoToC.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  propLogic1 _ _ fact86 (fun _ ↦ «conditional_rule.dyadic-implies-ccc» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact105 : RegularSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact100 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact106 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic29 _ _ _ fact105 fact92 (fun _ _ ↦ «conditional_rule.separable-regular-implies-weight-at-most-c» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact107 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic53 _ _ fact106 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact108 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact91 fact103 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact109 : ¬(DiscreteTopology TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic46 _ _ _ fact104 fact103 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (TopologyByExample.CantorCubeTwoToC.Space)) (h1 := h1))
theorem fact110 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic10 _ _ _ fact91 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-finite-homeo-implies-finite» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact111 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact91 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact112 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic62 _ _ _ _ fact87 fact91 fact102 (fun _ _ _ ↦ «conditional_rule.compact-homogeneous-hfpp-implies-connected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact113 : ¬(PerfectlyNormalSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact98 (fun _ ↦ «conditional_rule.perfectly-normal-implies-completely-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact114 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic2 _ _ fact113 (fun _ ↦ «conditional_rule.metrizable-implies-perfectly-normal» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact115 : TopologyByExample.OpenOrbitsSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic0 _ _ fact91 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact116 : ¬(TopologyByExample.RigidSpace TopologyByExample.CantorCubeTwoToC.Space) :=
  propLogic4 _ _ fact95 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact117 : TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ _ fact99 fact115 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact118 : T1Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact119 : T0Space TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact120 : TotallySeparatedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic7 _ _ _ fact99 fact119 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact121 : TotallyDisconnectedSpace TopologyByExample.CantorCubeTwoToC.Space :=
  propLogic1 _ _ fact120 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.CantorCubeTwoToC.Space)))
theorem fact122 : DiscreteTopology ℕ :=
  (by
    let X := ℕ
    exact (inferInstance))
theorem fact123 : ¬(Finite ℕ) :=
  have h224 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h224
  (by
    let X := ℕ
    let h_infinite := h224
    exact (Infinite.not_finite))
theorem fact124 : ¬(TopologyByExample.AbelianHomeomorphismGroup ℕ) :=
  propLogic13 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (ℕ)))
theorem fact125 : TopologyByExample.AdmitsTopologicalGroupStructure ℕ := TopologyByExample.PolishSpaces.nat_admitsTopologicalGroupStructure
theorem fact126 : TopologyByExample.BihomogeneousSpace ℕ :=
  propLogic0 _ _ fact125 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ)))
theorem fact127 : ¬(CompactSpace ℕ) :=
  propLogic13 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.discrete-compact-implies-finite» (X := (ℕ)))
theorem fact128 : TopologyByExample.CompactOpenHomeoGroup ℕ :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (ℕ)))
theorem fact129 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
theorem fact130 : ¬(Subsingleton ℕ) :=
  propLogic4 _ _ fact123 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (ℕ)))
theorem fact131 : ¬(PreconnectedSpace ℕ) :=
  propLogic13 _ _ _ fact122 fact130 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (ℕ)))
theorem fact132 : Countable ℕ :=
  have h239 : Countable ℕ := inferInstance
  let : Countable ℕ := h239
  (by
    let X := ℕ
    let h_countable := h239
    exact (inferInstance))
theorem fact133 : TopologyByExample.CountableDenseHomogeneousSpace ℕ :=
  propLogic1 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (ℕ)))
theorem fact134 : ¬(TopologyByExample.CountableHomeomorphismGroup ℕ) :=
  propLogic13 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (ℕ)))
theorem fact135 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
theorem fact136 : ¬(TopologyByExample.FiniteHomeomorphismGroup ℕ) :=
  propLogic4 _ _ fact134 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ)))
theorem fact137 : TopologyByExample.HomogeneousSpace ℕ :=
  propLogic0 _ _ fact126 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ)))
theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace ℕ :=
  propLogic1 _ _ fact137 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ)))
theorem fact139 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ) :=
  propLogic18 _ _ _ fact122 fact130 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (ℕ)))
theorem fact140 : LocallyConnectedSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
theorem fact141 : TopologicalSpace.MetrizableSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (ℕ)))
theorem fact142 : TopologyByExample.StronglyLocallyHomogeneousSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-slh» (X := (ℕ)))
theorem fact143 : TopologyByExample.OpenOrbitsSpace ℕ :=
  propLogic1 _ _ fact142 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ)))
theorem fact144 : ¬(TopologyByExample.RigidSpace ℕ) :=
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (ℕ)))
theorem fact145 : TopologyByExample.ScatteredSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (ℕ)))
theorem fact146 : SecondCountableTopology ℕ :=
  propLogic0 _ _ fact135 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
theorem fact147 : TopologicalSpace.SeparableSpace ℕ :=
  propLogic0 _ _ fact132 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℕ)))
theorem fact148 : T0Space ℕ :=
  propLogic0 _ _ fact145 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (ℕ)))
theorem fact149 : T2Space ℕ :=
  propLogic0 _ _ fact141 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℕ)))
theorem fact150 : T1Space ℕ :=
  propLogic1 _ _ fact149 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℕ)))
theorem fact151 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℕ) :=
  propLogic22 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (ℕ)))
theorem fact152 : ZeroDimensionalSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (ℕ)))
theorem fact153 : TotallySeparatedSpace ℕ :=
  propLogic7 _ _ _ fact152 fact148 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (ℕ)))
theorem fact154 : TotallyDisconnectedSpace ℕ :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (ℕ)))
theorem fact155 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic22 _ _ _ fact122 fact123 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
theorem fact156 : WeaklyLocallyCompactSpace ℕ :=
  propLogic0 _ _ fact122 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℕ)))
theorem fact157 : ¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  have h287 : ∃ a b : TopologyByExample.Spaces.Incidence.periodic.G, a * b ≠ b * a := TopologyByExample.Spaces.Incidence.periodic_noncomm
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_nonabelian := h287
    exact (TopologyByExample.Spaces.Incidence.Model.noncomm M h_nonabelian))
theorem fact158 : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact159 : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (inferInstance))
theorem fact160 : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.noetherian))
theorem fact161 : ¬(Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.Model.not_finite M))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact162 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h293 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3 h4
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    let : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h4
    exact («conditional_rule.countable-t1-noetherian-baire-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h288 : ¬(BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic59 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact158 fact159 fact160 fact161 h293
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact163 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h295 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.noetherian-implies-compact» (X := X) : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h294 : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic1 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact160 h295
  exact h294
theorem fact164 : TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.compactOpen M.sharp))
theorem fact165 : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.hyperconnected M.labels M.fc))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact166 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h300 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h298 : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact165 h300
  exact h298
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact167 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h301 : (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h297 : PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic1 (PreconnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyConnectedSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact166 h301
  exact h297
theorem fact168 : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    exact (TopologyByExample.Spaces.Incidence.unique M.sharp))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact169 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h304 : (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h302 : TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic9 (Countable (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact158 fact168 h304
  exact h302
theorem fact170 : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) :=
  have h307 : ∀ g : TopologyByExample.Spaces.Incidence.periodic.G, ∃ n : ℕ, 0 < n ∧ g ^ n = 1 := TopologyByExample.Spaces.Incidence.periodic_order
  (by
    let M := TopologyByExample.Spaces.Incidence.periodic
    let h_torsion := h307
    exact (TopologyByExample.Spaces.Incidence.torsion M.sharp h_torsion))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact171 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h308 : (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.discrete-torsion-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h305 : ¬(DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic3 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact170 fact161 h308
  exact h305
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact172 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h310 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.hyperconnected-implies-extremally-disconnected» (X := X) : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h309 : ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic1 (ExtremallyDisconnected (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact165 h310
  exact h309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact173 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h313 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h312 : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic1 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact168 h313
  exact h312
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact174 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h314 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h311 : ¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic10 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact173 fact161 h314
  exact h311
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact175 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h316 : (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.hyperconnected-isolated-point-implies-baire» (X := X) : BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h315 : ¬(TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic10 (BaireSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.HasIsolatedPoint (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (PreirreducibleSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact165 fact162 h316
  exact h315
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact176 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h319 : (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h318 : ¬(Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact157 h319
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact177 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h320 : (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h317 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic40 (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (Subsingleton (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact168 fact176 h320
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact178 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h322 : (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2
    let : TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    exact («conditional_rule.noetherian-kc-implies-finite» (X := X) : Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h321 : ¬(TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic10 (Finite (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.NoetherianSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact160 fact161 h322
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact179 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h324 : (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.compact-metrizable-uniquely-homogeneous-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h323 : ¬(TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic62 (CompactSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologicalSpace.MetrizableSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact163 fact168 fact171 h324
  exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact180 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h326 : (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h325 : TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic0 (TopologyByExample.HomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.OpenOrbitsSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact173 h326
  exact h325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact181 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h328 : (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := X) : TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h327 : ¬(TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic4 (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.RigidSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact157 h328
  exact h327
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact182 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := by
  have h331 : (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h330 : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := propLogic1 (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T1Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact159 h331
  exact h330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact183 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h332 : (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h2
    let : T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h3
    exact («conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := X) : DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h329 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic63 (DiscreteTopology (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T0Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact168 fact182 fact171 h332
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact184 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
  have h334 : (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) → (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic
    intro h1
    let : T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic) := h1
    exact («conditional_rule.t2-implies-kc» (X := X) : TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic))
  have h333 : ¬(T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) := propLogic4 (TopologyByExample.KCSpace (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) (T2Space (TopologyByExample.Spaces.Incidence.Model.X TopologyByExample.Spaces.Incidence.periodic)) fact178 h334
  exact h333
theorem fact185 : CompactSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact186 : TopologicalSpace.MetrizableSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact187 : WeaklyLocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact185 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact188 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic14 _ _ _ fact186 fact187 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact189 : PreconnectedSpace TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact190 : SecondCountableTopology TopologyByExample.PseudoArcConstruction.Space := inferInstance
theorem fact191 : TopologicalSpace.SeparableSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact190 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact192 : RegularSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact193 : LocallyCompactSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic14 _ _ _ fact192 fact187 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact194 : ¬(LocallyConnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_locallyConnectedSpace
theorem fact195 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic64 _ _ _ _ _ _ fact188 fact191 fact189 fact193 fact194 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact196 : TopologyByExample.HomogeneousSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_homogeneous
theorem fact197 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact196 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact198 : TopologyByExample.FixedPointProperty TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PolishSpaces.pseudoArc_fixedPointProperty
theorem fact199 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PolishSpaces.pseudoArc_not_hasCountableDispersionSet
theorem fact200 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact198 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact201 : TopologyByExample.OpenOrbitsSpace TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact196 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact202 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic22 _ _ _ fact188 fact195 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact203 : TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space := TopologyByExample.PseudoArcConstruction.totallyPathDisconnectedSpace
theorem fact204 : T1Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact203 (fun _ ↦ «conditional_rule.totally-path-disconnected-implies-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact205 : T0Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic1 _ _ fact204 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact206 : T2Space TopologyByExample.PseudoArcConstruction.Space :=
  propLogic0 _ _ fact186 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact207 : ¬(TotallyDisconnectedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact199 (fun _ ↦ «conditional_rule.totally-disconnected-implies-countable-dispersion-set» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact208 : ¬(TotallySeparatedSpace TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact207 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
theorem fact209 : TopologyByExample.AdmitsTopologicalGroupStructure ℚ := TopologyByExample.HomeoGroups.rat_admitsGroup
theorem fact210 : TopologyByExample.BihomogeneousSpace ℚ :=
  propLogic0 _ _ fact209 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℚ)))
theorem fact211 : ¬(WeaklyLocallyCompactSpace ℚ) := TopologyByExample.Rationals.not_weaklyLocallyCompactSpace
theorem fact212 : ¬(CompactSpace ℚ) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact213 : ¬(TopologyByExample.CompactOpenHomeoGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_compactOpenHomeoGroup
theorem fact214 : Countable ℚ := inferInstance
theorem fact215 : ¬(DiscreteTopology ℚ) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.discrete-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact216 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ℚ) :=
  propLogic30 _ _ _ fact214 fact215 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℚ)) (h2 := h2))
theorem fact217 : TopologyByExample.HomogeneousSpace ℚ :=
  propLogic0 _ _ fact210 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℚ)))
theorem fact218 : TopologyByExample.FinitelyManyOrbitsSpace ℚ :=
  propLogic1 _ _ fact217 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℚ)))
theorem fact219 : ¬(TopologyByExample.HasIsolatedPoint ℚ) := TopologyByExample.Rationals.not_hasIsolatedPoint
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem condition220 : Nonempty ℚ := by
  have h379 : Nonempty ℚ := inferInstance
  exact h379
theorem fact221 : ¬(Subsingleton ℚ) :=
  have _h380 : Nonempty ℚ := condition220
  propLogic4 _ _ fact219 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (ℚ)))
theorem fact222 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ℚ) :=
  propLogic18 _ _ _ fact209 fact221 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (ℚ)))
theorem fact223 : ¬(LocallyCompactSpace ℚ) :=
  propLogic2 _ _ fact211 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (ℚ)))
theorem fact224 : TopologicalSpace.MetrizableSpace ℚ := inferInstance
theorem fact225 : TopologyByExample.StronglyLocallyHomogeneousSpace ℚ := TopologyByExample.HomeoGroups.rat_slh
theorem fact226 : TopologyByExample.OpenOrbitsSpace ℚ :=
  propLogic1 _ _ fact225 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℚ)))
theorem fact227 : TopologicalSpace.SeparableSpace ℚ :=
  propLogic0 _ _ fact214 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (ℚ)))
theorem fact228 : T2Space ℚ :=
  propLogic0 _ _ fact224 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (ℚ)))
theorem fact229 : T1Space ℚ :=
  propLogic1 _ _ fact228 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (ℚ)))
theorem fact230 : T0Space ℚ :=
  propLogic1 _ _ fact229 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (ℚ)))
theorem fact231 : ¬(TopologyByExample.TorsionHomeomorphismGroup ℚ) := TopologyByExample.HomeoGroups.rat_not_torsion
theorem fact232 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.abelian
theorem fact233 : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := inferInstance
theorem fact234 : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.t0Space
theorem fact235 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact236 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h398 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h397 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact235 h398
  exact h397
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact237 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h399 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h396 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic0 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact236 h399
  exact h396
theorem fact238 : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.separable
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact239 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have h403 : (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.separable-implies-countable-chain-condition» (X := X) : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable)
  have h402 : ∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := propLogic1 (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (TopologicalSpace.SeparableSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact238 h403
  exact h402
theorem fact240 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := TopologyByExample.Spaces.RealLayeredSpace.not_countableHomeomorphismGroup
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact241 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h405 : (Countable TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : Countable TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h404 : ¬(Countable TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic3 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact235 fact240 h405
  exact h404
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact242 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h406 : (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.countable-chain-condition-discrete-implies-countable» (X := X) (h1 := h1) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h401 : ¬(DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic46 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (∀ S : Set (Set TopologyByExample.Spaces.RealLayeredSpace.X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) fact239 fact241 h406
  exact h401
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact243 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h407 : (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) → (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T1Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.alexandrov-t1-implies-discrete» (X := X) : DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h400 : ¬(T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic22 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (DiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact233 fact242 h407
  exact h400
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact244 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h408 : (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h395 : ¬(CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic65 (CompactSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) (T1Space TopologyByExample.Spaces.RealLayeredSpace.X) fact234 fact237 fact243 h408
  exact h395
theorem fact245 : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.ultraconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact246 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h413 : (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h412 : ¬(Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic4 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) fact240 h413
  exact h412
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact247 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h414 : (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.indiscrete-t0-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X)
  have h411 : ¬(IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic3 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (Subsingleton TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact234 fact246 h414
  exact h411
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact248 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h415 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : R0Space TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.ultraconnected-r0-implies-indiscrete» (X := X) : IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X)
  have h410 : ¬(R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic10 (IndiscreteTopology TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact245 fact247 h415
  exact h410
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact249 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h416 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.open-orbits-abelian-compact-open-homeo-group-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h409 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic66 (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact237 fact232 fact248 h416
  exact h409
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact250 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h419 : (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.ultraconnected-implies-path-connected» (X := X) : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h418 : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.UltraconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact245 h419
  exact h418
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact251 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h420 : (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.path-connected-implies-connected» (X := X) : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h417 : PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (PreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.PathPreconnectedSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact250 h420
  exact h417
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact252 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h422 : (Finite TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : Finite TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h421 : ¬(Finite TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic4 (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (Finite TopologyByExample.Spaces.RealLayeredSpace.X) fact241 h422
  exact h421
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact253 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h424 : (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.finite-homeo-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h423 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic4 (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact240 h424
  exact h423
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact254 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := by
  have h426 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X)
  have h425 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := propLogic1 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact236 h426
  exact h425
theorem fact255 : PreirreducibleSpace TopologyByExample.Spaces.RealLayeredSpace.X := TopologyByExample.Spaces.RealLayeredSpace.hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact256 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h428 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X)
  have h427 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic4 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.RealLayeredSpace.X) fact253 h428
  exact h427
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact257 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h430 : (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) → (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) → (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) → (Countable TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2 h3
    let : T0Space TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X := h2
    let : SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X := h3
    exact («conditional_rule.t0-alexandrov-second-countable-implies-countable» (X := X) : Countable TopologyByExample.Spaces.RealLayeredSpace.X)
  have h429 : ¬(SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic67 (AlexandrovDiscrete TopologyByExample.Spaces.RealLayeredSpace.X) (Countable TopologyByExample.Spaces.RealLayeredSpace.X) (SecondCountableTopology TopologyByExample.Spaces.RealLayeredSpace.X) (T0Space TopologyByExample.Spaces.RealLayeredSpace.X) fact234 fact233 fact241 h430
  exact h429
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem fact258 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := by
  have h432 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) → (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.RealLayeredSpace.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.RealLayeredSpace.X)
  have h431 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) := propLogic22 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.RealLayeredSpace.X) (R0Space TopologyByExample.Spaces.RealLayeredSpace.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.RealLayeredSpace.X) fact237 fact248 h432
  exact h431
theorem fact259 : ¬(CompactSpace TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compact
theorem fact260 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_compactOpenHomeoGroup
theorem fact261 : PreirreducibleSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.preirreducibleSpace
theorem fact262 : TopologyByExample.StronglyConnectedSpace TopologyByExample.RightOrderIntegers :=
  propLogic0 _ _ fact261 (fun _ ↦ «conditional_rule.hyperconnected-implies-strongly-connected» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact263 : ¬(IndiscreteTopology TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact259 (fun _ ↦ «conditional_rule.indiscrete-implies-compact» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact264 : ¬(CompletelyRegularSpace TopologyByExample.RightOrderIntegers) :=
  propLogic40 _ _ _ fact262 fact263 (fun _ _ ↦ «conditional_rule.strongly-connected-completely-regular-implies-indiscrete» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact265 : PreconnectedSpace TopologyByExample.RightOrderIntegers := inferInstance
theorem fact266 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.RightOrderIntegers := TopologyByExample.RightOrderIntegers.uniquelyHomogeneous
theorem fact267 : TopologyByExample.HomogeneousSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact268 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.RightOrderIntegers :=
  propLogic1 _ _ fact267 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact269 : ¬(Subsingleton TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact260 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact270 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.RightOrderIntegers) :=
  propLogic40 _ _ _ fact266 fact269 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact271 : T0Space TopologyByExample.RightOrderIntegers := inferInstance
theorem fact272 : ¬(T1Space TopologyByExample.RightOrderIntegers) := TopologyByExample.RightOrderIntegers.not_t1
theorem fact273 : ¬(T2Space TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact272 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact274 : ¬(TotallySeparatedSpace TopologyByExample.RightOrderIntegers) :=
  propLogic4 _ _ fact273 (fun _ ↦ «conditional_rule.totally-separated-implies-t2» (X := (TopologyByExample.RightOrderIntegers)))
theorem fact275 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.ThreePointDiscrete) := TopologyByExample.ThreePointDiscrete.not_abelian
theorem fact276 : Finite TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact277 : CompactSpace TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact278 : DiscreteTopology TopologyByExample.ThreePointDiscrete := inferInstance
theorem fact279 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-compact-open-homeo-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact280 : TopologyByExample.CountableEndomorphisms TopologyByExample.ThreePointDiscrete :=
  propLogic1 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-countable-endomorphisms» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact281 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact280 (fun _ ↦ «conditional_rule.countable-endomorphisms-implies-countable-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact282 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact283 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact276 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact284 : TopologyByExample.HasCofiniteTopology TopologyByExample.ThreePointDiscrete :=
  propLogic44 _ _ _ fact278 fact276 (fun _ _ ↦ «conditional_rule.discrete-finite-implies-has-cofinite-topology» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact285 : ¬(Subsingleton TopologyByExample.ThreePointDiscrete) :=
  propLogic4 _ _ fact275 (fun _ ↦ «conditional_rule.subsingleton-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact286 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.ThreePointDiscrete) :=
  propLogic18 _ _ _ fact278 fact285 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact287 : TopologicalSpace.MetrizableSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact288 : ¬(TopologyByExample.RigidSpace TopologyByExample.ThreePointDiscrete) :=
  propLogic4 _ _ fact275 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact289 : TopologyByExample.ScatteredSpace TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact278 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact290 : T0Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact289 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact291 : T1Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact284 (fun _ ↦ «conditional_rule.has-cofinite-topology-implies-t1» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact292 : T2Space TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact287 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.ThreePointDiscrete)))
theorem fact293 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.ThreePointDiscrete :=
  propLogic0 _ _ fact282 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.ThreePointDiscrete)))
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Shared02
