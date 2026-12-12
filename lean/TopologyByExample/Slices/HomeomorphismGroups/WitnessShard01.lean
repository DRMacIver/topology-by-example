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
public import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCircle
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.SuslinCantorCone
public import TopologyByExample.Spaces.WheelAdditionalProperties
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
Generated witness proof shard 01 for explicit study spaces.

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
private noncomputable abbrev sp0 := (TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)
private theorem fact0 : ¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared01.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (Circle)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared01.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared01.fact19 («conditional_rule.sum-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared01.fact3 («conditional_rule.sum-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle))) :=
  propLogic51 _ _ _ Shared01.fact2 («conditional_rule.sum-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nonempty Bool := by
  have h13 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h13
  have h12 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h13
    exact (inferInstance))
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty Circle := by
  have h15 : Nonempty Circle := TopologyByExample.Circle.nonempty
  exact h15
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle)) :=
  have _h14 : Nonempty Bool := condition5
  have _h16 : Nonempty Circle := condition6
  propLogic74 _ _ _ _ _ Shared03.fact4 Shared03.fact5 Shared01.fact8 Shared01.fact23 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (Circle)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nontrivial Circle := by
  have h20 : Nontrivial Circle := TopologyByExample.Circle.nontrivial
  exact h20
private theorem fact9 : ¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle))) :=
  have _h19 : Nonempty Bool := condition5
  have _h21 : Nontrivial Circle := condition8
  propLogic75 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact27 Shared01.fact10 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (Circle)))
private theorem fact10 : ¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic7 _ _ fact9 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact11 : ¬(PreconnectedSpace ((Bool) ⊕ (Circle))) :=
  have _h27 : Nonempty Bool := condition5
  have _h28 : Nonempty Circle := condition6
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact12 : ¬(TotallySeparatedSpace ((Bool) ⊕ (Circle))) :=
  propLogic76 _ _ _ Shared01.fact36 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic57 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology ((Bool) ⊕ (Circle))) :=
  propLogic76 _ _ _ Shared01.fact13 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle))) :=
  propLogic44 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((Bool) ⊕ (Circle))) (h2 := h2))
private theorem fact16 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic77 _ _ _ Shared03.fact13 Shared01.fact18 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact17 : TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact18 Shared01.fact29 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact18 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle))) :=
  propLogic78 _ _ _ Shared03.fact14 Shared01.fact26 («conditional_rule.sum-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact19 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic77 _ _ _ Shared03.fact17 Shared01.fact28 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact20 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle)) :=
  propLogic77 _ _ _ Shared03.fact9 Shared01.fact14 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle))) :=
  propLogic7 _ _ fact10 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := ((Bool) ⊕ (Circle))))
private theorem fact22 : T1Space ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact25 Shared01.fact34 («conditional_rule.sum-t1» (X := (Bool)) (Y := (Circle)))
private theorem fact23 : T2Space ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact24 Shared01.fact7 («conditional_rule.sum-t2» (X := (Bool)) (Y := (Circle)))
private theorem fact24 : CompactSpace ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact3 Shared01.fact5 («conditional_rule.sum-compact» (X := (Bool)) (Y := (Circle)))
private theorem fact25 : TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact16 Shared01.fact6 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (Circle)))
private theorem fact26 : ¬(Finite ((Bool) ⊕ (Circle))) :=
  propLogic76 _ _ _ Shared01.fact20 («conditional_rule.sum-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact27 : T0Space ((Bool) ⊕ (Circle)) :=
  propLogic52 _ _ _ Shared03.fact23 Shared01.fact33 («conditional_rule.sum-t0» (X := (Bool)) (Y := (Circle)))
private theorem fact28 : ¬(TopologyByExample.RigidSpace ((Bool) × (Circle))) :=
  have _h62 : Nonempty Bool := condition5
  have _h63 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact31 («conditional_rule.product-rigid-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact29 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h66 : Nonempty Bool := condition5
  have _h67 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact21 («conditional_rule.product-finite-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact30 : ¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h70 : Nonempty Bool := condition5
  have _h71 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact19 («conditional_rule.product-countable-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact31 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h74 : Nonempty Bool := condition5
  have _h75 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact3 («conditional_rule.product-abelian-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact32 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle))) :=
  have _h78 : Nonempty Bool := condition5
  have _h79 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact2 («conditional_rule.product-torsion-homeo-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact33 : CompactSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact3 Shared01.fact5 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact34 : T2Space ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact24 Shared01.fact7 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact35 : TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle)) :=
  propLogic19 _ _ _ fact33 fact34 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := ((Bool) × (Circle))))
private theorem fact36 : TopologyByExample.HomogeneousSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact15 Shared01.fact22 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact37 : TopologyByExample.BihomogeneousSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact1 Shared01.fact1 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact38 : ¬(PreconnectedSpace ((Bool) × (Circle))) :=
  have _h93 : Nonempty Bool := condition5
  have _h94 : Nonempty Circle := condition6
  propLogic60 _ _ _ Shared03.fact8 («conditional_rule.product-connected» (X := (Bool)) (Y := (Circle)))
private theorem fact39 : ¬(TotallySeparatedSpace ((Bool) × (Circle))) :=
  have _h97 : Nonempty Bool := condition5
  have _h98 : Nonempty Circle := condition6
  propLogic76 _ _ _ Shared01.fact36 («conditional_rule.product-totally-separated» (X := (Bool)) (Y := (Circle)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle))) :=
  propLogic57 _ _ _ fact38 fact39 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((Bool) × (Circle))) (h2 := h2))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace Circle) :=
  propLogic79 _ _ _ _ Shared01.fact32 Shared01.fact14 Shared01.fact13 (fun _ _ _ ↦ «conditional_rule.separable-cdh-uniquely-homogeneous-implies-discrete» (X := (Circle)))
private theorem fact42 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle))) :=
  have _h104 : Nonempty Bool := condition5
  have _h105 : Nonempty Circle := condition6
  propLogic80 _ _ _ _ _ Shared01.fact22 fact41 («conditional_rule.product-not-uniquely-homogeneous» (X := (Bool)) (Y := (Circle)))
private theorem fact43 : TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact13 Shared01.fact18 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact44 : TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact18 Shared01.fact29 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (Bool)) (Y := (Circle)))
private theorem fact45 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle))) :=
  have _h112 : Nonempty Bool := condition5
  have _h113 : Nonempty Circle := condition6
  propLogic51 _ _ _ Shared01.fact26 («conditional_rule.product-hfpp-reflects» (X := (Bool)) (Y := (Circle)))
private theorem fact46 : TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic81 _ _ _ _ _ Shared03.fact4 Shared01.fact28 («conditional_rule.product-slh-discrete» (X := (Bool)) (Y := (Circle)))
private theorem fact47 : TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle)) :=
  propLogic82 _ _ _ _ _ Shared03.fact4 Shared01.fact14 («conditional_rule.product-discrete-cdh» (X := (Bool)) (Y := (Circle)))
private theorem fact48 : TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact0 Shared01.fact0 (fun _ _ ↦ «conditional_rule.product-admits-topological-group-structure» (X := (Bool)) (Y := (Circle)))
private theorem fact49 : T1Space ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact25 Shared01.fact34 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact50 : TopologicalSpace.MetrizableSpace ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact16 Shared01.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact51 : ¬(DiscreteTopology ((Bool) × (Circle))) :=
  have _h126 : Nonempty Bool := condition5
  propLogic83 _ _ Shared01.fact13 («conditional_rule.product-discrete-second-factor» (X := (Bool)) (Y := (Circle)))
private theorem fact52 : ¬(Finite ((Bool) × (Circle))) :=
  have _h129 : Nonempty Bool := condition5
  have _h130 : Nonempty Circle := condition6
  propLogic76 _ _ _ Shared01.fact20 («conditional_rule.product-finite» (X := (Bool)) (Y := (Circle)))
private theorem fact53 : T0Space ((Bool) × (Circle)) :=
  propLogic77 _ _ _ Shared03.fact23 Shared01.fact33 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (Bool)) (Y := (Circle)))
private theorem fact54 : TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool) :=
  propLogic19 _ _ _ Shared00.fact10 Shared00.fact36 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → Bool)))
private theorem fact55 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool) := TopologyByExample.PolishSpaces.cantorSet_admitsTopologicalGroupStructure
private theorem fact56 : TopologyByExample.BihomogeneousSpace (ℕ → Bool) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → Bool)))
private theorem fact57 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool) := TopologyByExample.HomeoGroups.cantor_stronglyTwoHomogeneous
private theorem fact58 : ¬(PreconnectedSpace (ℕ → Bool)) :=
  propLogic43 _ _ Shared03.fact8 («conditional_rule.countable-power-connected» (X := (Bool)))
private theorem fact59 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool)) :=
  propLogic44 _ _ _ fact58 Shared00.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (ℕ → Bool)) (h2 := h2))
private theorem fact60 : TopologyByExample.OpenOrbitsSpace (ℕ → Bool) :=
  propLogic4 _ _ Shared00.fact0 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ → Bool)))
private theorem fact61 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → Bool)) :=
  propLogic5 _ _ _ Shared00.fact17 Shared00.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty (ℕ → Bool) := by
  have h147 : Nonempty (ℕ → Bool) := inferInstance
  exact h147
private theorem fact63 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool) :=
  have _h148 : Nonempty (ℕ → Bool) := condition62
  propLogic84 _ _ _ _ _ _ Shared00.fact10 Shared00.fact28 Shared00.fact31 Shared00.fact35 fact61 (fun _ _ _ _ h5 ↦ «conditional_rule.compact-zero-dim-2nd-t1-no-iso-nonempty-implies-cdh» (X := (ℕ → Bool)) (h5 := h5))
private theorem fact64 : TopologyByExample.StronglyTwoHomogeneousSpace Circle := TopologyByExample.HomeoGroups.circle_stronglyTwoHomogeneous
private theorem fact65 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic51 _ _ _ Shared00.fact32 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact66 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ Shared00.fact21 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact67 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ Shared00.fact18 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact68 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ Shared00.fact7 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact69 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic51 _ _ _ Shared00.fact20 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nontrivial TopologyByExample.RigidDendrite := by
  have h161 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h161
private theorem fact71 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h162 : Nontrivial TopologyByExample.RigidDendrite := condition70
  have _h163 : Nonempty (ℕ → Bool) := condition62
  propLogic85 _ _ _ _ _ Shared03.fact54 Shared00.fact39 Shared03.fact51 fact54 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h166 : Nontrivial TopologyByExample.RigidDendrite := condition70
  have _h167 : Nonempty (ℕ → Bool) := condition62
  propLogic86 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact54 Shared00.fact39 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty TopologyByExample.RigidDendrite := by
  have h173 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h173
private theorem fact75 : ¬(PreconnectedSpace (sp0)) :=
  have _h174 : Nonempty TopologyByExample.RigidDendrite := condition74
  have _h175 : Nonempty (ℕ → Bool) := condition62
  propLogic55 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact76 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact75 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic57 _ _ _ fact75 fact76 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact78 : ¬(DiscreteTopology (sp0)) :=
  propLogic76 _ _ _ Shared00.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact79 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic44 _ _ _ fact75 fact78 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact80 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h185 : Nontrivial TopologyByExample.RigidDendrite := condition70
  have _h186 : Nonempty (ℕ → Bool) := condition62
  propLogic58 _ _ _ _ Shared03.fact54 Shared00.fact39 Shared03.fact66 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact81 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic60 _ _ _ Shared03.fact71 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact82 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h191 : Nontrivial TopologyByExample.RigidDendrite := condition70
  have _h192 : Nonempty (ℕ → Bool) := condition62
  propLogic59 _ _ _ _ Shared03.fact54 Shared00.fact39 Shared03.fact69 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact83 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic6 _ _ fact81 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact84 : TopologicalSpace.SeparableSpace (ℕ → Bool) :=
  propLogic1 _ _ Shared03.fact22 («conditional_rule.countable-power-separable» (X := (Bool)))
private theorem fact85 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h199 : Nontrivial TopologyByExample.RigidDendrite := condition70
  have _h200 : Nonempty (ℕ → Bool) := condition62
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact59 fact84 Shared03.fact54 Shared00.fact39 Shared03.fact60 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic7 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact87 : T1Space (sp0) :=
  propLogic52 _ _ _ Shared03.fact64 Shared00.fact35 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact88 : T2Space (sp0) :=
  propLogic52 _ _ _ Shared03.fact50 Shared00.fact36 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact89 : CompactSpace (sp0) :=
  propLogic52 _ _ _ Shared03.fact49 Shared00.fact10 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact90 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic52 _ _ _ Shared03.fact70 Shared00.fact26 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact91 : ¬(Finite (sp0)) :=
  propLogic76 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
private theorem fact92 : T0Space (sp0) :=
  propLogic52 _ _ _ Shared03.fact72 Shared00.fact4 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ → Bool)))
-- 00000100001101101110100: sum(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness18 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (Circle))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (Circle)))) ∧ (T1Space ((Bool) ⊕ (Circle))) ∧ (T2Space ((Bool) ⊕ (Circle))) ∧ (CompactSpace ((Bool) ⊕ (Circle))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (Circle))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (Circle)))) ∧ (¬(Finite ((Bool) ⊕ (Circle)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact9, fact10, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact11, fact25, fact14, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises18 : Core.studyRow ((Bool) ⊕ (Circle)) = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  Core.mk_realises 1535008 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact9) (dec_false fact10) (dec_false fact13) (dec_false fact15) (dec_true fact16) (dec_true fact17) (dec_false fact18) (dec_true fact19) (dec_true fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_true fact24) (dec_false fact11) (dec_true fact25) (dec_false fact14) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow18 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1535008 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (Circle)), inferInstance, fact27, realises18⟩
-- 00000111001101111110100: product(finite-discrete, circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness23 : (¬(TopologyByExample.RigidSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((Bool) × (Circle)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) × (Circle))) ∧ (TopologyByExample.HomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.BihomogeneousSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) × (Circle)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) × (Circle)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((Bool) × (Circle))) ∧ (TopologyByExample.OpenOrbitsSpace ((Bool) × (Circle))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((Bool) × (Circle)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((Bool) × (Circle))) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) × (Circle))) ∧ (T1Space ((Bool) × (Circle))) ∧ (T2Space ((Bool) × (Circle))) ∧ (CompactSpace ((Bool) × (Circle))) ∧ (¬(PreconnectedSpace ((Bool) × (Circle)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) × (Circle))) ∧ (¬(DiscreteTopology ((Bool) × (Circle)))) ∧ (¬(Finite ((Bool) × (Circle)))) := ⟨fact28, fact29, fact30, fact31, fact32, fact35, fact36, fact37, fact40, fact42, fact43, fact44, fact45, fact46, fact47, fact48, fact49, fact34, fact33, fact38, fact50, fact51, fact52⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises23 : Core.studyRow ((Bool) × (Circle)) = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  Core.mk_realises 1567968 (dec_false fact28) (dec_false fact29) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_true fact35) (dec_true fact36) (dec_true fact37) (dec_false fact40) (dec_false fact42) (dec_true fact43) (dec_true fact44) (dec_false fact45) (dec_true fact46) (dec_true fact47) (dec_true fact48) (dec_true fact49) (dec_true fact34) (dec_true fact33) (dec_false fact38) (dec_true fact50) (dec_false fact51) (dec_false fact52)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow23 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1567968 : Nat).testBit i.val) :=
  ⟨((Bool) × (Circle)), inferInstance, fact53, realises23⟩
-- 00000111101101111110100: cantor-set
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (¬(TopologyByExample.RigidSpace (ℕ → Bool))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → Bool))) ∧ (TopologyByExample.CompactOpenHomeoGroup (ℕ → Bool)) ∧ (TopologyByExample.HomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → Bool))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → Bool)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → Bool)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → Bool))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → Bool)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → Bool)) ∧ (T1Space (ℕ → Bool)) ∧ (T2Space (ℕ → Bool)) ∧ (CompactSpace (ℕ → Bool)) ∧ (¬(PreconnectedSpace (ℕ → Bool))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → Bool)) ∧ (¬(DiscreteTopology (ℕ → Bool))) ∧ (¬(Finite (ℕ → Bool))) := ⟨Shared00.fact32, Shared00.fact21, Shared00.fact18, Shared00.fact7, Shared00.fact20, fact54, Shared00.fact17, fact56, fact57, fact59, Shared00.fact22, fact60, Shared00.fact24, Shared00.fact0, fact63, fact55, Shared00.fact35, Shared00.fact36, Shared00.fact10, fact58, Shared00.fact26, Shared00.fact6, Shared00.fact19⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow (ℕ → Bool) = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  Core.mk_realises 1568224 (dec_false Shared00.fact32) (dec_false Shared00.fact21) (dec_false Shared00.fact18) (dec_false Shared00.fact7) (dec_false Shared00.fact20) (dec_true fact54) (dec_true Shared00.fact17) (dec_true fact56) (dec_true fact57) (dec_false fact59) (dec_true Shared00.fact22) (dec_true fact60) (dec_false Shared00.fact24) (dec_true Shared00.fact0) (dec_true fact63) (dec_true fact55) (dec_true Shared00.fact35) (dec_true Shared00.fact36) (dec_true Shared00.fact10) (dec_false fact58) (dec_true Shared00.fact26) (dec_false Shared00.fact6) (dec_false Shared00.fact19)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1568224 : Nat).testBit i.val) :=
  ⟨(ℕ → Bool), inferInstance, Shared00.fact4, realises28⟩
-- 00000111101101111111100: circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.RigidSpace Circle)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup Circle)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup Circle)) ∧ (TopologyByExample.CompactOpenHomeoGroup Circle) ∧ (TopologyByExample.HomogeneousSpace Circle) ∧ (TopologyByExample.BihomogeneousSpace Circle) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Circle) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace Circle)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Circle) ∧ (TopologyByExample.OpenOrbitsSpace Circle) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Circle)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Circle) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Circle) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Circle) ∧ (T1Space Circle) ∧ (T2Space Circle) ∧ (CompactSpace Circle) ∧ (PreconnectedSpace Circle) ∧ (TopologicalSpace.MetrizableSpace Circle) ∧ (¬(DiscreteTopology Circle)) ∧ (¬(Finite Circle)) := ⟨Shared01.fact31, Shared01.fact21, Shared01.fact19, Shared01.fact3, Shared01.fact2, Shared01.fact8, Shared01.fact22, Shared01.fact1, fact64, fact41, Shared01.fact18, Shared01.fact29, Shared01.fact26, Shared01.fact28, Shared01.fact14, Shared01.fact0, Shared01.fact34, Shared01.fact7, Shared01.fact5, Shared01.fact10, Shared01.fact6, Shared01.fact13, Shared01.fact20⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow (Circle) = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  Core.mk_realises 2092512 (dec_false Shared01.fact31) (dec_false Shared01.fact21) (dec_false Shared01.fact19) (dec_false Shared01.fact3) (dec_false Shared01.fact2) (dec_true Shared01.fact8) (dec_true Shared01.fact22) (dec_true Shared01.fact1) (dec_true fact64) (dec_false fact41) (dec_true Shared01.fact18) (dec_true Shared01.fact29) (dec_false Shared01.fact26) (dec_true Shared01.fact28) (dec_true Shared01.fact14) (dec_true Shared01.fact0) (dec_true Shared01.fact34) (dec_true Shared01.fact7) (dec_true Shared01.fact5) (dec_true Shared01.fact10) (dec_true Shared01.fact6) (dec_false Shared01.fact13) (dec_false Shared01.fact20)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2092512 : Nat).testBit i.val) :=
  ⟨(Circle), inferInstance, Shared01.fact33, realises29⟩
-- 00000100000010001110100: sum(rigid-dendrite, cantor-set)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness62 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)))) := ⟨fact65, fact66, fact67, fact68, fact69, fact71, fact72, fact73, fact77, fact79, fact80, fact81, fact82, fact83, fact85, fact86, fact87, fact88, fact89, fact75, fact90, fact78, fact91⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises62 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)) = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  Core.mk_realises 1511456 (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_true fact71) (dec_false fact72) (dec_false fact73) (dec_false fact77) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact82) (dec_false fact83) (dec_false fact85) (dec_false fact86) (dec_true fact87) (dec_true fact88) (dec_true fact89) (dec_false fact75) (dec_true fact90) (dec_false fact78) (dec_false fact91)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow62 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511456 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ → Bool)), inferInstance, fact92, realises62⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
