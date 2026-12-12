/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CardinalitySpaceCoverage
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
import TopologyByExample.Theorems.CocountableTopology
import TopologyByExample.Theorems.CofiniteTopology
import TopologyByExample.Theorems.CoherentOpenUnion
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactPathlessCone
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Connectedness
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
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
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
import TopologyByExample.Theorems.PolishSpacesExamples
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
Generated witness proof shard 00 for explicit study spaces.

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
namespace TopologyByExample.Slices.HomeomorphismGroups.Witnesses
open TopologyByExample.Slices.HomeomorphismGroups.Witnesses.Core
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic12 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic3 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact6 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic45 _ _ Shared02.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact7 : ¬(Countable (ℕ → ℕ)) :=
  propLogic12 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic26 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℕ → ℕ)))
private theorem fact9 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact10 : T0Space (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact22 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact11 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic47 _ _ Shared02.fact7 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic48 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact13 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact14 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic3 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic49 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic8 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic1 _ _ Shared02.fact15 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact19 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic8 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic46 _ _ fact19 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact21 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact22 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact26 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact23 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic50 _ _ _ _ Shared02.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (ℕ → ℕ) := by
  have h40 : Nonempty (ℕ → ℕ) := inferInstance
  exact h40
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h41 : Nonempty (ℕ → ℕ) := condition24
  propLogic51 _ _ _ _ _ fact20 fact21 fact22 fact23 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact26 : T1Space (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact24 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact27 : T2Space (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact23 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic52 _ _ Shared02.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic52 _ _ Shared02.fact8 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic46 _ _ Shared02.fact16 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact31 : ¬(Finite (ℕ → ℕ)) :=
  propLogic9 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty Bool := by
  have h57 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h57
  have h56 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h57
    exact (inferInstance))
  exact h56
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty Circle := by
  have h59 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h59
private theorem fact34 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h58 : Nonempty Bool := condition32
  have _h60 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact29 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact35 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h63 : Nonempty Bool := condition32
  have _h64 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact36 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h67 : Nonempty Bool := condition32
  have _h68 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact37 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h71 : Nonempty Bool := condition32
  have _h72 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h75 : Nonempty Bool := condition32
  have _h76 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact39 : CompactSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact35 Shared01.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact40 : T2Space ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact54 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact41 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic19 _ _ _ fact39 fact40 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact42 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact46 Shared01.fact25 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact43 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact33 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact44 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h90 : Nonempty Bool := condition32
  have _h91 : Nonempty Circle := condition33
  propLogic54 _ _ _ Shared02.fact39 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact45 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h94 : Nonempty Bool := condition32
  have _h95 : Nonempty Circle := condition33
  propLogic36 _ _ _ Shared01.fact34 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact46 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic55 _ _ _ fact44 fact45 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact47 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic56 _ _ _ _ Shared01.fact30 Shared01.fact14 Shared01.fact13 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact48 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h101 : Nonempty Bool := condition32
  have _h102 : Nonempty Circle := condition33
  propLogic57 _ _ _ _ _ Shared01.fact25 fact47 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact44 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact50 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact49 Shared01.fact27 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact51 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h109 : Nonempty Bool := condition32
  have _h110 : Nonempty Circle := condition33
  propLogic34 _ _ _ Shared01.fact24 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact52 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic58 _ _ _ _ _ Shared02.fact36 Shared01.fact26 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact53 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic59 _ _ _ _ _ Shared02.fact36 Shared01.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact54 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact32 Shared01.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact55 : T1Space ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact55 Shared01.fact32 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact56 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact47 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact57 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h123 : Nonempty Bool := condition32
  propLogic60 _ _ Shared01.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact58 : ¬(Finite ((Bool) × (Circle))) :=
  have _h126 : Nonempty Bool := condition32
  have _h127 : Nonempty Circle := condition33
  propLogic36 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact59 : T0Space ((Bool) × (Circle)) :=
  propLogic53 _ _ _ Shared02.fact53 Shared01.fact31 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact60 : ZeroDimensionalSpace Bool :=
  propLogic3 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
private theorem fact61 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic46 _ _ fact60 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact62 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic8 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
private theorem fact63 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic46 _ _ fact62 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact64 : SecondCountableTopology (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact52 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact65 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic47 _ _ Shared02.fact38 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact66 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic61 _ _ _ _ _ fact61 fact63 fact64 fact65 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact68 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic12 _ _ fact67 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
private theorem fact69 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic3 _ _ Shared02.fact46 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact70 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact71 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic11 _ _ _ fact69 fact70 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
private theorem fact72 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
private theorem fact73 : T0Space (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact53 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact74 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic48 _ _ _ _ fact72 fact73 fact65 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact75 : CompactSpace (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact35 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact76 : T2Space (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact54 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact77 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic19 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact78 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact79 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact80 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact81 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic49 _ _ _ _ fact72 fact73 fact65 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact82 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact83 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic8 _ _ fact72 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact84 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic1 _ _ Shared02.fact45 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
private theorem fact85 : T1Space (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact55 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact86 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic11 _ _ _ fact69 fact65 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty (ℕ → Bool) := by
  have h176 : Nonempty (ℕ → Bool) := inferInstance
  exact h176
private theorem fact88 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h177 : Nonempty (ℕ → Bool) := condition87
  propLogic62 _ _ _ _ _ _ fact75 fact61 fact64 fact85 fact86 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact89 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic52 _ _ Shared02.fact39 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact90 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic46 _ _ Shared02.fact47 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact91 : ¬(Finite (ℕ → Bool)) :=
  propLogic9 _ _ fact70 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact92 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨fact1, fact3, fact8, fact12, fact2, fact0, fact4, fact14, fact15, fact16, fact5, fact17, fact18, fact9, fact25, fact13, fact26, fact27, fact28, fact29, fact30, fact11, fact31⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false fact1) (dec_false fact3) (dec_false fact8) (dec_false fact12) (dec_false fact2) (dec_false fact0) (dec_true fact4) (dec_true fact14) (dec_true fact15) (dec_false fact16) (dec_true fact5) (dec_true fact17) (dec_false fact18) (dec_true fact9) (dec_true fact25) (dec_true fact13) (dec_true fact26) (dec_true fact27) (dec_false fact28) (dec_false fact29) (dec_true fact30) (dec_false fact11) (dec_false fact31)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, fact10, realises5⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact34, fact35, fact36, fact37, fact38, fact41, fact42, fact43, fact46, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact55, fact40, fact39, fact44, fact56, fact57, fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_false fact38) (dec_true fact41) (dec_true fact42) (dec_true fact43) (dec_false fact46) (dec_false fact48) (dec_true fact49) (dec_true fact50) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_true fact54) (dec_true fact55) (dec_true fact40) (dec_true fact39) (dec_false fact44) (dec_true fact56) (dec_false fact57) (dec_false fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact59, realises23⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨fact66, fact68, fact71, fact74, fact67, fact77, fact69, fact79, fact80, fact81, fact82, fact83, fact84, fact72, fact88, fact78, fact85, fact76, fact75, fact89, fact90, fact65, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false fact66) (dec_false fact68) (dec_false fact71) (dec_false fact74) (dec_false fact67) (dec_true fact77) (dec_true fact69) (dec_true fact79) (dec_true fact80) (dec_false fact81) (dec_true fact82) (dec_true fact83) (dec_false fact84) (dec_true fact72) (dec_true fact88) (dec_true fact78) (dec_true fact85) (dec_true fact76) (dec_true fact75) (dec_false fact89) (dec_true fact90) (dec_false fact65) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, fact73, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared01.fact29, Shared01.fact21, Shared01.fact19, Shared01.fact3, Shared01.fact2, Shared01.fact8, Shared01.fact25, Shared01.fact1, fact92, fact47, Shared01.fact18, Shared01.fact27, Shared01.fact24, Shared01.fact26, Shared01.fact14, Shared01.fact0, Shared01.fact32, Shared01.fact7, Shared01.fact5, Shared01.fact10, Shared01.fact6, Shared01.fact13, Shared01.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared01.fact29) (dec_false Shared01.fact21) (dec_false Shared01.fact19) (dec_false Shared01.fact3) (dec_false Shared01.fact2) (dec_true Shared01.fact8) (dec_true Shared01.fact25) (dec_true Shared01.fact1) (dec_true fact92) (dec_false fact47) (dec_true Shared01.fact18) (dec_true Shared01.fact27) (dec_false Shared01.fact24) (dec_true Shared01.fact26) (dec_true Shared01.fact14) (dec_true Shared01.fact0) (dec_true Shared01.fact32) (dec_true Shared01.fact7) (dec_true Shared01.fact5) (dec_true Shared01.fact10) (dec_true Shared01.fact6) (dec_false Shared01.fact13) (dec_false Shared01.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared01.fact31, realises29⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
