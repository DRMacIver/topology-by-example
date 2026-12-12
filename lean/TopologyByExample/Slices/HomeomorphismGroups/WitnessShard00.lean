/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared01
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared02
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared03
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
public import TopologyByExample.Spaces.CWCompactLandmarks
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
private noncomputable abbrev sp0 := (ℕ → Bool) ⊕ (Circle × unitInterval)
private theorem fact0 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.RigidSpace (ℕ → ℕ)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact2 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ)) := TopologyByExample.HomeoGroups.baire_not_torsion
private theorem fact3 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic2 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → ℕ)))
private theorem fact4 : TopologyByExample.HomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ Shared02.fact13 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (ℕ)))
private theorem fact5 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → ℕ)))
private theorem fact6 : ¬(SigmaCompactSpace (ℕ → ℕ)) :=
  propLogic41 _ _ Shared02.fact5 («conditional_rule.countable-power-sigma-compact» (X := (ℕ)))
private theorem fact7 : ¬(Countable (ℕ → ℕ)) :=
  propLogic2 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-sigma-compact» (X := (ℕ → ℕ)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic17 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.countable-homeo-finitely-many-orbits-implies-countable» (X := (ℕ → ℕ)))
private theorem fact9 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_slh
private theorem fact10 : T0Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact22 («conditional_rule.countable-power-t0» (X := (ℕ)))
private theorem fact11 : ¬(DiscreteTopology (ℕ → ℕ)) :=
  propLogic43 _ _ Shared02.fact7 («conditional_rule.countable-power-discrete» (X := (ℕ)))
private theorem fact12 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ)) :=
  propLogic44 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact13 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact14 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic0 _ _ fact13 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact15 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact16 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic45 _ _ _ _ fact9 fact10 fact11 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → ℕ)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact9 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → ℕ)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ)) :=
  propLogic29 _ _ Shared02.fact15 («conditional_rule.countable-power-hfpp-reflects» (X := (ℕ)))
private theorem fact19 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic4 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact20 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic42 _ _ fact19 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact21 : TopologicalSpace.SeparableSpace (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact21 («conditional_rule.countable-power-separable» (X := (ℕ)))
private theorem fact22 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact26 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact23 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic46 _ _ _ _ Shared02.fact5 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (ℕ → ℕ) := by
  have h40 : Nonempty (ℕ → ℕ) := inferInstance
  exact h40
private theorem fact25 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h41 : Nonempty (ℕ → ℕ) := condition24
  propLogic47 _ _ _ _ _ fact20 fact21 fact22 fact23 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact26 : T1Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact24 («conditional_rule.countable-power-t1» (X := (ℕ)))
private theorem fact27 : T2Space (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact23 («conditional_rule.countable-power-t2» (X := (ℕ)))
private theorem fact28 : ¬(CompactSpace (ℕ → ℕ)) :=
  propLogic48 _ _ Shared02.fact5 («conditional_rule.countable-power-compact» (X := (ℕ)))
private theorem fact29 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic48 _ _ Shared02.fact8 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (ℕ → ℕ) :=
  propLogic42 _ _ Shared02.fact16 («conditional_rule.countable-power-metrizable» (X := (ℕ)))
private theorem fact31 : ¬(Finite (ℕ → ℕ)) :=
  propLogic3 _ _ fact0 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact32 : ZeroDimensionalSpace Bool :=
  propLogic0 _ _ Shared03.fact5 (fun _ ↦ «conditional_rule.discrete-implies-zero-dimensional» (X := (Bool)))
private theorem fact33 : ZeroDimensionalSpace (ℕ → Bool) :=
  propLogic42 _ _ fact32 («conditional_rule.countable-power-zero-dimensional» (X := (Bool)))
private theorem fact34 : TopologicalSpace.IsCompletelyMetrizableSpace Bool :=
  propLogic4 _ _ Shared03.fact5 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (Bool)))
private theorem fact35 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → Bool) :=
  propLogic42 _ _ fact34 («conditional_rule.countable-power-completely-metrizable» (X := (Bool)))
private theorem fact36 : SecondCountableTopology (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact21 («conditional_rule.countable-power-second-countable» (X := (Bool)))
private theorem fact37 : ¬(DiscreteTopology (ℕ → Bool)) :=
  propLogic43 _ _ Shared03.fact7 («conditional_rule.countable-power-discrete» (X := (Bool)))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (ℕ → Bool)) :=
  propLogic49 _ _ _ _ _ fact33 fact35 fact36 fact37 (fun _ _ _ _ ↦ «conditional_rule.zero-dim-polish-rigid-implies-discrete» (X := (ℕ → Bool)))
private theorem fact39 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool)) := TopologyByExample.HomeoGroups.cantor_not_torsion
private theorem fact40 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool)) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (ℕ → Bool)))
private theorem fact41 : TopologyByExample.HomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ Shared03.fact15 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (Bool)))
private theorem fact42 : ¬(Countable (ℕ → Bool)) := TopologyByExample.CardinalitySpaceCoverage.cantor_not_countable
private theorem fact43 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool)) :=
  propLogic6 _ _ _ fact41 fact42 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (ℕ → Bool)))
private theorem fact44 : TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_slh
private theorem fact45 : T0Space (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact22 («conditional_rule.countable-power-t0» (X := (Bool)))
private theorem fact46 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool)) :=
  propLogic44 _ _ _ _ fact44 fact45 fact37 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact47 : CompactSpace (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact4 («conditional_rule.countable-power-compact» (X := (Bool)))
private theorem fact48 : T2Space (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact23 («conditional_rule.countable-power-t2» (X := (Bool)))
private theorem fact49 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic11 _ _ _ fact47 fact48 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact50 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact51 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact50 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact52 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact53 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic45 _ _ _ _ fact44 fact45 fact37 (fun _ _ _ ↦ «conditional_rule.slh-uniquely-homogeneous-t0-implies-discrete» (X := (ℕ → Bool)))
private theorem fact54 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact55 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact56 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool)) :=
  propLogic29 _ _ Shared03.fact14 («conditional_rule.countable-power-hfpp-reflects» (X := (Bool)))
private theorem fact57 : T1Space (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact24 («conditional_rule.countable-power-t1» (X := (Bool)))
private theorem fact58 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic6 _ _ _ fact41 fact37 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nonempty (ℕ → Bool) := by
  have h100 : Nonempty (ℕ → Bool) := inferInstance
  exact h100
private theorem fact60 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h101 : Nonempty (ℕ → Bool) := condition59
  propLogic50 _ _ _ _ _ _ fact47 fact33 fact36 fact57 fact58 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact61 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic48 _ _ Shared03.fact8 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact62 : TopologicalSpace.MetrizableSpace (ℕ → Bool) :=
  propLogic42 _ _ Shared03.fact16 («conditional_rule.countable-power-metrizable» (X := (Bool)))
private theorem fact63 : ¬(Finite (ℕ → Bool)) :=
  propLogic3 _ _ fact42 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (ℕ → Bool)))
private theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic51 _ _ _ fact38 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact66 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ fact40 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact67 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ fact43 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact68 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ fact46 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact69 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ fact39 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact70 : CompactSpace (sp0) :=
  propLogic52 _ _ _ fact47 Shared01.fact38 («conditional_rule.sum-compact» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact71 : T2Space (sp0) :=
  propLogic52 _ _ _ fact48 Shared01.fact57 («conditional_rule.sum-t2» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact72 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic11 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (sp0)))
private theorem fact73 : ¬(LocallyConnectedSpace (ℕ → Bool)) :=
  propLogic53 _ _ _ Shared03.fact8 («conditional_rule.countable-power-locally-connected» (X := (Bool)))
private theorem fact74 : LocallyConnectedSpace Circle :=
  propLogic0 _ _ Shared01.fact16 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (Circle)))
private theorem fact75 : LocallyConnectedSpace unitInterval :=
  propLogic0 _ _ Shared00.fact79 (fun _ ↦ «conditional_rule.cw-complex-implies-locally-connected» (X := (unitInterval)))
private theorem fact76 : LocallyConnectedSpace (Circle × unitInterval) :=
  propLogic11 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (Circle)) (Y := (unitInterval)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nonempty Circle := by
  have h136 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h136
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty unitInterval := by
  have h138 : Nonempty unitInterval := inferInstance
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition79 : Nonempty (Circle × unitInterval) := by
  have h137 : Nonempty Circle := condition77
  let : Nonempty Circle := h137
  have h139 : Nonempty unitInterval := condition78
  let : Nonempty unitInterval := h139
  have h135 : Nonempty (Circle × unitInterval) := inferInstance
  exact h135
private theorem fact80 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h134 : Nonempty (ℕ → Bool) := condition59
  have _h140 : Nonempty (Circle × unitInterval) := condition79
  propLogic54 _ _ _ fact73 fact76 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact81 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact82 : ¬(PreconnectedSpace (sp0)) :=
  have _h146 : Nonempty (ℕ → Bool) := condition59
  have _h147 : Nonempty (Circle × unitInterval) := condition79
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact83 : ¬(TotallySeparatedSpace (Circle × unitInterval)) :=
  have _h151 : Nonempty Circle := condition77
  have _h152 : Nonempty unitInterval := condition78
  propLogic23 _ _ _ Shared01.fact35 («conditional_rule.product-totally-separated» (X := (Circle)) (Y := (unitInterval)))
private theorem fact84 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic56 _ _ _ fact83 («conditional_rule.sum-totally-separated» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact85 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic57 _ _ _ fact82 fact84 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact86 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact87 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic21 _ _ _ fact54 Shared01.fact42 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact88 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic56 _ _ _ Shared01.fact48 («conditional_rule.sum-open-orbits» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact89 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic58 _ _ _ fact56 Shared01.fact44 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact90 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic3 _ _ fact88 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact91 : SecondCountableTopology (sp0) :=
  propLogic52 _ _ _ fact36 Shared01.fact51 («conditional_rule.sum-second-countable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact92 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  propLogic59 _ _ _ fact91 fact88 (fun _ _ ↦ «conditional_rule.second-countable-cdh-implies-open-orbits» (X := (sp0)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact81 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact94 : T1Space (sp0) :=
  propLogic52 _ _ _ fact57 Shared01.fact56 («conditional_rule.sum-t1» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact95 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic52 _ _ _ fact62 Shared01.fact47 («conditional_rule.sum-metrizable» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact96 : ¬(DiscreteTopology (sp0)) :=
  propLogic60 _ _ _ fact37 («conditional_rule.sum-discrete» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact97 : ¬(Finite (sp0)) :=
  propLogic60 _ _ _ fact63 («conditional_rule.sum-finite» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
private theorem fact98 : T0Space (sp0) :=
  propLogic52 _ _ _ fact45 Shared01.fact55 («conditional_rule.sum-t0» (X := (ℕ → Bool)) (Y := (Circle × unitInterval)))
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
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨fact38, fact40, fact43, fact46, fact39, fact49, fact41, fact51, fact52, fact53, fact54, fact55, fact56, fact44, fact60, fact50, fact57, fact48, fact47, fact61, fact62, fact37, fact63⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false fact38) (dec_false fact40) (dec_false fact43) (dec_false fact46) (dec_false fact39) (dec_true fact49) (dec_true fact41) (dec_true fact51) (dec_true fact52) (dec_false fact53) (dec_true fact54) (dec_true fact55) (dec_false fact56) (dec_true fact44) (dec_true fact60) (dec_true fact50) (dec_true fact57) (dec_true fact48) (dec_true fact47) (dec_false fact61) (dec_true fact62) (dec_false fact37) (dec_false fact63)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, fact45, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared01.fact29, Shared01.fact21, Shared01.fact19, Shared01.fact3, Shared01.fact2, Shared01.fact8, Shared01.fact25, Shared01.fact1, fact64, Shared01.fact36, Shared01.fact18, Shared01.fact27, Shared01.fact24, Shared01.fact26, Shared01.fact14, Shared01.fact0, Shared01.fact33, Shared01.fact7, Shared01.fact5, Shared01.fact10, Shared01.fact6, Shared01.fact13, Shared01.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared01.fact29) (dec_false Shared01.fact21) (dec_false Shared01.fact19) (dec_false Shared01.fact3) (dec_false Shared01.fact2) (dec_true Shared01.fact8) (dec_true Shared01.fact25) (dec_true Shared01.fact1) (dec_true fact64) (dec_false Shared01.fact36) (dec_true Shared01.fact18) (dec_true Shared01.fact27) (dec_false Shared01.fact24) (dec_true Shared01.fact26) (dec_true Shared01.fact14) (dec_true Shared01.fact0) (dec_true Shared01.fact33) (dec_true Shared01.fact7) (dec_true Shared01.fact5) (dec_true Shared01.fact10) (dec_true Shared01.fact6) (dec_false Shared01.fact13) (dec_false Shared01.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared01.fact32, realises29⟩
-- 00000100001000001110100: sum(cantor-set, closed-annulus)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (T1Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (T2Space ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (CompactSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(PreconnectedSpace ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → Bool) ⊕ (Circle × unitInterval))) ∧ (¬(DiscreteTopology ((ℕ → Bool) ⊕ (Circle × unitInterval)))) ∧ (¬(Finite ((ℕ → Bool) ⊕ (Circle × unitInterval)))) := ⟨fact65, fact66, fact67, fact68, fact69, fact72, fact80, fact81, fact85, fact86, fact87, fact88, fact89, fact90, fact92, fact93, fact94, fact71, fact70, fact82, fact95, fact96, fact97⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((ℕ → Bool) ⊕ (Circle × unitInterval)) = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  Core.mk_realises 1508384 (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact72) (dec_false fact80) (dec_false fact81) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact92) (dec_false fact93) (dec_true fact94) (dec_true fact71) (dec_true fact70) (dec_false fact82) (dec_true fact95) (dec_false fact96) (dec_false fact97)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1508384 : Nat).testBit i.val) :=
  ⟨((ℕ → Bool) ⊕ (Circle × unitInterval)), inferInstance, fact98, realises62⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
