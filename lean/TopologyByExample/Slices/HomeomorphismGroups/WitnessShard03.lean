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
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DyadicSolenoid
public import TopologyByExample.Spaces.IndecomposableExamples
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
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
import TopologyByExample.Theorems.ExcludedPointTopologies
import TopologyByExample.Theorems.FilterAttachment
import TopologyByExample.Theorems.FortSpaces
import TopologyByExample.Theorems.FortissimoSpaces
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HewittRealcompactification
import TopologyByExample.Theorems.HomeomorphismGroupBoost
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.IndependentLinkedMatrix
import TopologyByExample.Theorems.Indiscrete
import TopologyByExample.Theorems.IntervalGaps
import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Theorems.LinkedFilterRecursion
import TopologyByExample.Theorems.LowerSetTopology
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.OnePointWithTop
import TopologyByExample.Theorems.OpenNatExtension
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.PSpacesPermanence
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishBiconnectedDispersion
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesCore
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
import TopologyByExample.Theorems.SlitCompletion
import TopologyByExample.Theorems.SmallClasses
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
Generated witness proof shard 03 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Bool) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_torsion
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ fact0 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact2 : ¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact1 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact3 : TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space := TopologyByExample.PolishSpaces.dyadicSolenoid_admitsTopologicalGroupStructure
private theorem fact4 : TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact3 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact5 : TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact4 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact6 : ¬(TopologyByExample.HasCountableDispersionSet TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.PolishSpaces.dyadicSolenoid_not_hasCountableDispersionSet
private theorem fact7 : ¬(Countable TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ fact6 (fun _ ↦ «conditional_rule.countable-implies-countable-dispersion-set» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact8 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic7 _ _ _ fact5 fact7 (fun _ _ ↦ «conditional_rule.homogeneous-countable-homeo-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact9 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space) :=
  propLogic2 _ _ _ fact4 fact0 (fun _ _ ↦ «conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact10 : CompactSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact11 : TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact12 : T2Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact13 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space :=
  propLogic11 _ _ _ fact10 fact12 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact14 : ¬(TopologyByExample.PathPreconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_pathPreconnectedSpace
private theorem fact15 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_totallyPathDisconnectedSpace
private theorem fact16 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic52 _ _ _ fact14 fact15 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-path-connected-implies-totally-path-disconnected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h2 := h2))
private theorem fact17 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.HomeoGroups.dyadicSolenoid_not_uniquelyHomogeneous
private theorem fact18 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact19 : TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact5 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact20 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_biconnected
private theorem fact21 : ¬(Subsingleton TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact20 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact22 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space) :=
  propLogic3 _ _ _ fact3 fact21 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact23 : T1Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact12 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact24 : PreconnectedSpace TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact25 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic66 _ _ _ _ _ fact23 fact24 fact15 fact14 (fun _ _ _ h4 ↦ «conditional_rule.slh-t1-connected-not-tpd-implies-path-connected» (X := (TopologyByExample.DyadicSolenoid.Space)) (h4 := h4))
private theorem fact26 : WeaklyLocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact10 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact27 : TopologicalSpace.IsCompletelyMetrizableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic17 _ _ _ fact11 fact26 (fun _ _ ↦ «conditional_rule.metrizable-weakly-locally-compact-implies-completely-metrizable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact28 : SecondCountableTopology TopologyByExample.DyadicSolenoid.Space := inferInstance
private theorem fact29 : TopologicalSpace.SeparableSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact28 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact30 : RegularSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic0 _ _ fact11 (fun _ ↦ «conditional_rule.metrizable-implies-regular» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact31 : LocallyCompactSpace TopologyByExample.DyadicSolenoid.Space :=
  propLogic17 _ _ _ fact30 fact26 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact32 : ¬(LocallyConnectedSpace TopologyByExample.DyadicSolenoid.Space) := TopologyByExample.DyadicSolenoid.not_locallyConnectedSpace
private theorem fact33 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space) :=
  propLogic67 _ _ _ _ _ _ fact27 fact29 fact24 fact31 fact32 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact34 : ¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space) :=
  propLogic8 _ _ fact32 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact35 : ¬(Finite TopologyByExample.DyadicSolenoid.Space) :=
  propLogic5 _ _ fact7 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact36 : T0Space TopologyByExample.DyadicSolenoid.Space :=
  propLogic1 _ _ fact23 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.DyadicSolenoid.Space)))
private theorem fact37 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic68 _ _ _ Shared00.fact11 Shared00.fact0 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
private theorem fact38 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic69 _ _ _ fact37 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic0 _ _ Shared00.fact2 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty Bool := by
  have h59 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h59
  have h58 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h59
    exact (inferInstance))
  exact h58
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition41 : Nonempty TopologyByExample.RigidDendrite := by
  have h61 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h61
private theorem fact42 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h60 : Nonempty Bool := condition40
  have _h62 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic70 _ _ _ _ _ Shared00.fact4 fact39 Shared01.fact33 Shared01.fact42 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic1 _ _ fact39 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
private theorem fact44 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h67 : Nonempty Bool := condition40
  have _h68 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic48 _ _ _ _ _ Shared00.fact4 fact43 Shared01.fact38 Shared01.fact42 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
private theorem fact46 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h71 : Nonempty Bool := condition40
  have _h72 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic48 _ _ _ _ _ Shared00.fact4 fact45 Shared01.fact20 Shared01.fact42 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact47 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic0 _ _ fact39 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
private theorem fact48 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h77 : Nonempty Bool := condition40
  have _h78 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic71 _ _ _ _ _ Shared00.fact4 fact47 Shared01.fact34 Shared01.fact42 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact49 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h81 : Nonempty Bool := condition40
  have _h82 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic48 _ _ _ _ _ Shared00.fact4 Shared00.fact5 Shared01.fact23 Shared01.fact42 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition50 : Nontrivial TopologyByExample.RigidDendrite := by
  have h86 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h86
private theorem fact51 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h85 : Nonempty Bool := condition40
  have _h87 : Nontrivial TopologyByExample.RigidDendrite := condition50
  propLogic49 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact21 Shared01.fact26 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact52 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic8 _ _ fact51 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact53 : ¬(PreconnectedSpace (sp0)) :=
  have _h93 : Nonempty Bool := condition40
  have _h94 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact54 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic51 _ _ _ Shared01.fact49 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact55 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic52 _ _ _ fact53 fact54 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact56 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact51 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact57 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h102 : Nonempty Bool := condition40
  have _h103 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic72 _ _ _ _ Shared00.fact4 Shared01.fact42 Shared01.fact40 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact58 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h106 : Nonempty Bool := condition40
  have _h107 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic73 _ _ _ _ Shared00.fact4 Shared01.fact42 Shared01.fact45 («conditional_rule.sum-dn-open-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact59 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h110 : Nonempty Bool := condition40
  have _h111 : Nonempty TopologyByExample.RigidDendrite := condition41
  propLogic59 _ _ _ _ Shared00.fact4 Shared01.fact43 Shared01.fact42 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact60 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic5 _ _ fact58 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact61 : TopologicalSpace.SeparableSpace Bool :=
  propLogic0 _ _ Shared00.fact17 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
private theorem fact62 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h118 : Nonempty Bool := condition40
  have _h119 : Nontrivial TopologyByExample.RigidDendrite := condition50
  propLogic74 _ _ _ _ _ _ _ _ _ _ _ fact61 Shared03.fact82 Shared00.fact21 Shared01.fact26 Shared01.fact37 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact63 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic8 _ _ fact52 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact64 : T1Space (sp0) :=
  propLogic54 _ _ _ Shared00.fact20 Shared03.fact71 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact65 : T2Space (sp0) :=
  propLogic54 _ _ _ Shared00.fact19 Shared03.fact66 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact66 : CompactSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact3 Shared03.fact64 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact67 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic54 _ _ _ Shared00.fact13 Shared03.fact79 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact68 : ¬(DiscreteTopology (sp0)) :=
  propLogic51 _ _ _ Shared01.fact36 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact69 : ¬(Finite (sp0)) :=
  propLogic51 _ _ _ Shared03.fact75 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact70 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared00.fact18 Shared03.fact84 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact71 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic0 _ _ Shared00.fact4 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem fact72 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic42 _ _ _ Shared00.fact12 fact45 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact73 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact74 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact75 : Subsingleton Empty := inferInstance
private theorem fact76 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact77 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact78 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact79 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic1 _ _ fact73 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact80 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact81 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact82 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact83 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic0 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact84 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact85 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact86 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact87 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic7 _ _ _ fact75 fact86 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact88 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact89 : DiscreteTopology Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact90 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic1 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact91 : TopologyByExample.EmbeddableInRealLine Empty := TopologyByExample.PolishSpaces.embeddableInRealLine_of_isEmpty
private theorem fact92 : TotallyDisconnectedSpace Empty :=
  propLogic75 _ _ _ _ fact91 fact80 fact86 (fun _ _ h3 ↦ «conditional_rule.embeddable-in-real-line-homogeneous-not-td-implies-group» (X := (Empty)) (h3 := h3))
private theorem fact93 : T1Space Empty :=
  propLogic1 _ _ fact92 (fun _ ↦ «conditional_rule.totally-disconnected-implies-t1» (X := (Empty)))
private theorem fact94 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Empty)))
private theorem fact95 : T2Space Empty :=
  propLogic0 _ _ fact94 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (Empty)))
private theorem fact96 : Finite Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact97 : CompactSpace Empty :=
  propLogic1 _ _ fact96 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact98 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic1 _ _ fact75 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact99 : PreconnectedSpace Empty :=
  propLogic0 _ _ fact98 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact100 : T0Space Empty :=
  propLogic1 _ _ fact93 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (Empty)))
-- 00000111001100011111100: dyadic-solenoid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness21 : (¬(TopologyByExample.RigidSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.HomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.BihomogeneousSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologyByExample.OpenOrbitsSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.DyadicSolenoid.Space)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.DyadicSolenoid.Space) ∧ (T1Space TopologyByExample.DyadicSolenoid.Space) ∧ (T2Space TopologyByExample.DyadicSolenoid.Space) ∧ (CompactSpace TopologyByExample.DyadicSolenoid.Space) ∧ (PreconnectedSpace TopologyByExample.DyadicSolenoid.Space) ∧ (TopologicalSpace.MetrizableSpace TopologyByExample.DyadicSolenoid.Space) ∧ (¬(DiscreteTopology TopologyByExample.DyadicSolenoid.Space)) ∧ (¬(Finite TopologyByExample.DyadicSolenoid.Space)) := ⟨fact2, fact1, fact8, fact9, fact0, fact13, fact5, fact4, fact16, fact17, fact18, fact19, fact22, fact25, fact33, fact3, fact23, fact12, fact10, fact24, fact11, fact34, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises21 : Core.studyRow (TopologyByExample.DyadicSolenoid.Space) = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  Core.mk_realises 2067680 (dec_false fact2) (dec_false fact1) (dec_false fact8) (dec_false fact9) (dec_false fact0) (dec_true fact13) (dec_true fact5) (dec_true fact4) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_true fact19) (dec_false fact22) (dec_false fact25) (dec_false fact33) (dec_true fact3) (dec_true fact23) (dec_true fact12) (dec_true fact10) (dec_true fact24) (dec_true fact11) (dec_false fact34) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow21 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (2067680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.DyadicSolenoid.Space), inferInstance, fact36, realises21⟩
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact38, fact42, fact44, fact46, fact48, fact49, fact51, fact52, fact55, fact56, fact57, fact58, fact59, fact60, fact62, fact63, fact64, fact65, fact66, fact53, fact67, fact68, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact38) (dec_true fact42) (dec_true fact44) (dec_true fact46) (dec_true fact48) (dec_true fact49) (dec_false fact51) (dec_false fact52) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact58) (dec_true fact59) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_true fact64) (dec_true fact65) (dec_true fact66) (dec_false fact53) (dec_true fact67) (dec_false fact68) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact70, realises44⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨fact37, fact39, fact43, fact45, fact47, Shared00.fact5, Shared00.fact12, Shared00.fact1, fact71, fact72, Shared00.fact10, Shared00.fact15, Shared00.fact11, Shared00.fact14, Shared00.fact8, Shared00.fact0, Shared00.fact20, Shared00.fact19, Shared00.fact3, Shared00.fact7, Shared00.fact13, Shared00.fact4, Shared00.fact2⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false fact37) (dec_true fact39) (dec_true fact43) (dec_true fact45) (dec_true fact47) (dec_true Shared00.fact5) (dec_true Shared00.fact12) (dec_true Shared00.fact1) (dec_true fact71) (dec_true fact72) (dec_true Shared00.fact10) (dec_true Shared00.fact15) (dec_false Shared00.fact11) (dec_true Shared00.fact14) (dec_true Shared00.fact8) (dec_true Shared00.fact0) (dec_true Shared00.fact20) (dec_true Shared00.fact19) (dec_true Shared00.fact3) (dec_false Shared00.fact7) (dec_true Shared00.fact13) (dec_true Shared00.fact4) (dec_true Shared00.fact2)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared00.fact18, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact73, fact74, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83, fact84, fact85, fact87, fact88, fact90, fact86, fact93, fact95, fact97, fact99, fact94, fact89, fact96⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact73) (dec_true fact74) (dec_true fact76) (dec_true fact77) (dec_true fact78) (dec_true fact79) (dec_true fact80) (dec_true fact81) (dec_true fact82) (dec_true fact83) (dec_true fact84) (dec_true fact85) (dec_false fact87) (dec_true fact88) (dec_true fact90) (dec_false fact86) (dec_true fact93) (dec_true fact95) (dec_true fact97) (dec_true fact99) (dec_true fact94) (dec_true fact89) (dec_true fact96)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact100, realises55⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
