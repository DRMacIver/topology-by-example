/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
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
import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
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
import TopologyByExample.Theorems.HomeomorphismGroupExamples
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
Generated witness proof shard 04 for explicit study spaces.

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
private theorem fact0 : ¬(TopologyByExample.RigidSpace Bool) :=
  propLogic86 _ _ _ Shared02.fact41 Shared02.fact30 (fun _ h2 ↦ «conditional_rule.rigid-not-hfpp-implies-not-admits-group» (X := (Bool)) (h2 := h2))
private theorem fact1 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic87 _ _ _ fact0 («conditional_rule.sum-not-rigid-clauses» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact2 : TopologyByExample.FiniteHomeomorphismGroup Bool :=
  propLogic3 _ _ Shared02.fact32 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (Bool)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition3 : Nonempty Bool := by
  have h9 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h9
  have h8 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h9
    exact (inferInstance))
  exact h8
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition4 : Nonempty TopologyByExample.RigidDendrite := by
  have h11 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h11
private theorem fact5 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h10 : Nonempty Bool := condition3
  have _h12 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic88 _ _ _ _ _ Shared02.fact34 fact2 Shared03.fact48 Shared03.fact58 («conditional_rule.sum-dn-finite-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact6 : TopologyByExample.CountableHomeomorphismGroup Bool :=
  propLogic8 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (Bool)))
private theorem fact7 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h17 : Nonempty Bool := condition3
  have _h18 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic48 _ _ _ _ _ Shared02.fact34 fact6 Shared03.fact54 Shared03.fact58 («conditional_rule.sum-dn-countable-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact8 : TopologyByExample.AbelianHomeomorphismGroup Bool := TopologyByExample.HomeoGroups.bool_abelian
private theorem fact9 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h21 : Nonempty Bool := condition3
  have _h22 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic48 _ _ _ _ _ Shared02.fact34 fact8 Shared03.fact38 Shared03.fact58 («conditional_rule.sum-dn-abelian-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact10 : TopologyByExample.TorsionHomeomorphismGroup Bool :=
  propLogic3 _ _ fact2 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (Bool)))
private theorem fact11 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h27 : Nonempty Bool := condition3
  have _h28 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic89 _ _ _ _ _ Shared02.fact34 fact10 Shared03.fact49 Shared03.fact58 («conditional_rule.sum-dn-torsion-homeo» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact12 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h31 : Nonempty Bool := condition3
  have _h32 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic48 _ _ _ _ _ Shared02.fact34 Shared02.fact35 Shared03.fact41 Shared03.fact58 («conditional_rule.sum-dn-compact-open» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition13 : Nontrivial TopologyByExample.RigidDendrite := by
  have h36 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h36
private theorem fact14 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h35 : Nonempty Bool := condition3
  have _h37 : Nontrivial TopologyByExample.RigidDendrite := condition13
  propLogic49 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact51 Shared03.fact44 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact15 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ fact14 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact16 : ¬(PreconnectedSpace (sp0)) :=
  have _h43 : Nonempty Bool := condition3
  have _h44 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact17 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic51 _ _ _ Shared03.fact64 («conditional_rule.sum-totally-separated» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact18 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic52 _ _ _ fact16 fact17 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact19 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact14 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact20 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h52 : Nonempty Bool := condition3
  have _h53 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic90 _ _ _ _ Shared02.fact34 Shared03.fact58 Shared03.fact56 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact21 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic51 _ _ _ Shared03.fact61 («conditional_rule.sum-open-orbits» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact22 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h58 : Nonempty Bool := condition3
  have _h59 : Nonempty TopologyByExample.RigidDendrite := condition4
  propLogic61 _ _ _ _ Shared02.fact34 Shared03.fact59 Shared03.fact58 («conditional_rule.sum-dn-hfpp-right» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact23 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact21 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact24 : TopologicalSpace.SeparableSpace Bool :=
  propLogic3 _ _ Shared02.fact47 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (Bool)))
private theorem fact25 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h66 : Nonempty Bool := condition3
  have _h67 : Nontrivial TopologyByExample.RigidDendrite := condition13
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ fact24 Shared03.fact46 Shared02.fact51 Shared03.fact44 Shared03.fact53 («conditional_rule.sum-td-connected-symmetry» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact26 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ fact15 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact27 : T1Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact50 Shared03.fact47 («conditional_rule.sum-t1» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact28 : T2Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact49 Shared03.fact40 («conditional_rule.sum-t2» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact29 : CompactSpace (sp0) :=
  propLogic54 _ _ _ Shared02.fact33 Shared03.fact39 («conditional_rule.sum-compact» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact30 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic54 _ _ _ Shared02.fact43 Shared03.fact60 («conditional_rule.sum-metrizable» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact31 : ¬(DiscreteTopology (sp0)) :=
  propLogic51 _ _ _ Shared03.fact52 («conditional_rule.sum-discrete» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact32 : ¬(Finite (sp0)) :=
  propLogic51 _ _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : T0Space (sp0) :=
  propLogic54 _ _ _ Shared02.fact48 Shared03.fact62 («conditional_rule.sum-t0» (X := (Bool)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : ¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_rigid
private theorem fact35 : Finite TopologyByExample.FourPointCrown := inferInstance
private theorem fact36 : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-finite-homeomorphism-group» (X := (TopologyByExample.FourPointCrown)))
private theorem fact37 : TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact36 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (TopologyByExample.FourPointCrown)))
private theorem fact38 : TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.abelian
private theorem fact39 : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact36 (fun _ ↦ «conditional_rule.finite-homeo-implies-torsion-homeo» (X := (TopologyByExample.FourPointCrown)))
private theorem fact40 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (TopologyByExample.FourPointCrown)))
private theorem fact41 : T0Space TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.t0Space
private theorem fact42 : TopologyByExample.ScatteredSpace TopologyByExample.FourPointCrown :=
  propLogic22 _ _ _ fact35 fact41 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.FourPointCrown)))
private theorem fact43 : ¬(T1Space TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_t1Space
private theorem fact44 : ¬(T2Space TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact43 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact45 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown) :=
  propLogic10 _ _ fact44 (fun _ ↦ «conditional_rule.metrizable-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact46 : ¬(DiscreteTopology TopologyByExample.FourPointCrown) :=
  propLogic10 _ _ fact45 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact47 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic85 _ _ _ fact42 fact46 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact48 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic0 _ _ _ fact41 fact43 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (TopologyByExample.FourPointCrown)))
private theorem fact49 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact48 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact50 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic11 _ _ fact47 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact51 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown :=
  propLogic3 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)))
private theorem fact52 : PreconnectedSpace TopologyByExample.FourPointCrown := TopologyByExample.FourPointCrown.preconnectedSpace
private theorem fact53 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown) :=
  propLogic13 _ _ _ fact52 fact47 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (TopologyByExample.FourPointCrown)))
private theorem fact54 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown) := TopologyByExample.FourPointCrown.not_hfpp
private theorem fact55 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic92 _ _ _ _ fact38 fact41 fact46 (fun _ _ _ ↦ «conditional_rule.slh-abelian-t0-implies-discrete» (X := (TopologyByExample.FourPointCrown)))
private theorem fact56 : Countable TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-countable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact57 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown) :=
  propLogic81 _ _ _ fact56 fact46 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.FourPointCrown)) (h2 := h2))
private theorem fact58 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown) :=
  propLogic0 _ _ _ fact41 fact44 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (TopologyByExample.FourPointCrown)))
private theorem fact59 : CompactSpace TopologyByExample.FourPointCrown :=
  propLogic8 _ _ fact35 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.FourPointCrown)))
private theorem fact60 : TopologyByExample.StronglyTwoHomogeneousSpace Bool :=
  propLogic3 _ _ Shared02.fact34 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (Bool)))
private theorem fact61 : TopologyByExample.UniquelyHomogeneousSpace Bool :=
  propLogic25 _ _ _ Shared02.fact42 fact8 (fun _ _ ↦ «conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := (Bool)))
private theorem fact62 : TopologyByExample.RigidSpace Empty := TopologyByExample.PolishSpaces.rigid_of_isEmpty
private theorem fact63 : TopologyByExample.FiniteHomeomorphismGroup Empty :=
  propLogic8 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-finite-homeomorphism-group» (X := (Empty)))
private theorem fact64 : Subsingleton Empty := inferInstance
private theorem fact65 : TopologyByExample.CountableHomeomorphismGroup Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-countable-homeomorphism-group» (X := (Empty)))
private theorem fact66 : TopologyByExample.AbelianHomeomorphismGroup Empty :=
  propLogic8 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (Empty)))
private theorem fact67 : TopologyByExample.TorsionHomeomorphismGroup Empty :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-torsion-homeomorphism-group» (X := (Empty)))
private theorem fact68 : TopologyByExample.CompactOpenHomeoGroup Empty :=
  propLogic8 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (Empty)))
private theorem fact69 : TopologyByExample.HomogeneousSpace Empty := TopologyByExample.PolishSpaces.homogeneous_of_isEmpty
private theorem fact70 : TopologyByExample.BihomogeneousSpace Empty := TopologyByExample.PolishSpaces.bihomogeneous_of_isEmpty
private theorem fact71 : TopologyByExample.StronglyTwoHomogeneousSpace Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Empty)))
private theorem fact72 : TopologyByExample.UniquelyHomogeneousSpace Empty :=
  propLogic3 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Empty)))
private theorem fact73 : TopologyByExample.FinitelyManyOrbitsSpace Empty :=
  propLogic8 _ _ fact69 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (Empty)))
private theorem fact74 : TopologyByExample.OpenOrbitsSpace Empty :=
  propLogic3 _ _ fact69 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (Empty)))
private theorem fact75 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty) := TopologyByExample.PolishSpaces.empty_not_admitsTopologicalGroupStructure
private theorem fact76 : ¬(TopologyByExample.HomeomorphismFixedPointProperty Empty) :=
  propLogic9 _ _ _ fact64 fact75 (fun _ _ ↦ «conditional_rule.subsingleton-hfpp-implies-admits-group» (X := (Empty)))
private theorem fact77 : TopologyByExample.StronglyLocallyHomogeneousSpace Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-locally-homogeneous» (X := (Empty)))
private theorem fact78 : DiscreteTopology Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (Empty)))
private theorem fact79 : TopologyByExample.CountableDenseHomogeneousSpace Empty :=
  propLogic8 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-countable-dense-homogeneous» (X := (Empty)))
private theorem fact80 : TopologyByExample.CWComplexSpace Empty := TopologyByExample.empty_cwComplexSpace
private theorem fact81 : T2Space Empty :=
  propLogic3 _ _ fact80 (fun _ ↦ «conditional_rule.cw-complex-implies-t2» (X := (Empty)))
private theorem fact82 : T1Space Empty :=
  propLogic8 _ _ fact81 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (Empty)))
private theorem fact83 : Finite Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Empty)))
private theorem fact84 : CompactSpace Empty :=
  propLogic8 _ _ fact83 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (Empty)))
private theorem fact85 : TopologyByExample.BiconnectedSpace Empty :=
  propLogic8 _ _ fact64 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (Empty)))
private theorem fact86 : PreconnectedSpace Empty :=
  propLogic3 _ _ fact85 (fun _ ↦ «conditional_rule.biconnected-implies-connected» (X := (Empty)))
private theorem fact87 : TopologicalSpace.MetrizableSpace Empty :=
  propLogic3 _ _ fact78 (fun _ ↦ «conditional_rule.discrete-implies-metrizable» (X := (Empty)))
private theorem fact88 : T0Space Empty :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.rigid-implies-t0» (X := (Empty)))
-- 01111100000010001110100: sum(finite-discrete, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness44 : (¬(TopologyByExample.RigidSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Bool) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Bool) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact1, fact5, fact7, fact9, fact11, fact12, fact14, fact15, fact18, fact19, fact20, fact21, fact22, fact23, fact25, fact26, fact27, fact28, fact29, fact16, fact30, fact31, fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises44 : Core.studyRow ((Bool) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  Core.mk_realises 1511486 (dec_false fact1) (dec_true fact5) (dec_true fact7) (dec_true fact9) (dec_true fact11) (dec_true fact12) (dec_false fact14) (dec_false fact15) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_false fact23) (dec_false fact25) (dec_false fact26) (dec_true fact27) (dec_true fact28) (dec_true fact29) (dec_false fact16) (dec_true fact30) (dec_false fact31) (dec_false fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow44 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511486 : Nat).testBit i.val) :=
  ⟨((Bool) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact33, realises44⟩
-- 01111100001000000011001: four-point-crown
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness45 : (¬(TopologyByExample.RigidSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CountableHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.FourPointCrown) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.FourPointCrown)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.FourPointCrown)) ∧ (¬(T1Space TopologyByExample.FourPointCrown)) ∧ (¬(T2Space TopologyByExample.FourPointCrown)) ∧ (CompactSpace TopologyByExample.FourPointCrown) ∧ (PreconnectedSpace TopologyByExample.FourPointCrown) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.FourPointCrown)) ∧ (¬(DiscreteTopology TopologyByExample.FourPointCrown)) ∧ (Finite TopologyByExample.FourPointCrown) := ⟨fact34, fact36, fact37, fact38, fact39, fact40, fact47, fact48, fact49, fact50, fact51, fact53, fact54, fact55, fact57, fact58, fact43, fact44, fact59, fact52, fact45, fact46, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises45 : Core.studyRow (TopologyByExample.FourPointCrown) = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  Core.mk_realises 4981822 (dec_false fact34) (dec_true fact36) (dec_true fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_false fact50) (dec_true fact51) (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact57) (dec_false fact58) (dec_false fact43) (dec_false fact44) (dec_true fact59) (dec_true fact52) (dec_false fact45) (dec_false fact46) (dec_true fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow45 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4981822 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.FourPointCrown), inferInstance, fact41, realises45⟩
-- 01111111111101111110111: finite-discrete
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness47 : (¬(TopologyByExample.RigidSpace Bool)) ∧ (TopologyByExample.FiniteHomeomorphismGroup Bool) ∧ (TopologyByExample.CountableHomeomorphismGroup Bool) ∧ (TopologyByExample.AbelianHomeomorphismGroup Bool) ∧ (TopologyByExample.TorsionHomeomorphismGroup Bool) ∧ (TopologyByExample.CompactOpenHomeoGroup Bool) ∧ (TopologyByExample.HomogeneousSpace Bool) ∧ (TopologyByExample.BihomogeneousSpace Bool) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Bool) ∧ (TopologyByExample.UniquelyHomogeneousSpace Bool) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Bool) ∧ (TopologyByExample.OpenOrbitsSpace Bool) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Bool)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Bool) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Bool) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Bool) ∧ (T1Space Bool) ∧ (T2Space Bool) ∧ (CompactSpace Bool) ∧ (¬(PreconnectedSpace Bool)) ∧ (TopologicalSpace.MetrizableSpace Bool) ∧ (DiscreteTopology Bool) ∧ (Finite Bool) := ⟨fact0, fact2, fact6, fact8, fact10, Shared02.fact35, Shared02.fact42, Shared02.fact31, fact60, fact61, Shared02.fact40, Shared02.fact45, Shared02.fact41, Shared02.fact44, Shared02.fact38, Shared02.fact30, Shared02.fact50, Shared02.fact49, Shared02.fact33, Shared02.fact37, Shared02.fact43, Shared02.fact34, Shared02.fact32⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises47 : Core.studyRow (Bool) = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  Core.mk_realises 7860222 (dec_false fact0) (dec_true fact2) (dec_true fact6) (dec_true fact8) (dec_true fact10) (dec_true Shared02.fact35) (dec_true Shared02.fact42) (dec_true Shared02.fact31) (dec_true fact60) (dec_true fact61) (dec_true Shared02.fact40) (dec_true Shared02.fact45) (dec_false Shared02.fact41) (dec_true Shared02.fact44) (dec_true Shared02.fact38) (dec_true Shared02.fact30) (dec_true Shared02.fact50) (dec_true Shared02.fact49) (dec_true Shared02.fact33) (dec_false Shared02.fact37) (dec_true Shared02.fact43) (dec_true Shared02.fact34) (dec_true Shared02.fact32)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow47 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7860222 : Nat).testBit i.val) :=
  ⟨(Bool), inferInstance, Shared02.fact48, realises47⟩
-- 11111111111101101111111: empty-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness55 : (TopologyByExample.RigidSpace Empty) ∧ (TopologyByExample.FiniteHomeomorphismGroup Empty) ∧ (TopologyByExample.CountableHomeomorphismGroup Empty) ∧ (TopologyByExample.AbelianHomeomorphismGroup Empty) ∧ (TopologyByExample.TorsionHomeomorphismGroup Empty) ∧ (TopologyByExample.CompactOpenHomeoGroup Empty) ∧ (TopologyByExample.HomogeneousSpace Empty) ∧ (TopologyByExample.BihomogeneousSpace Empty) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Empty) ∧ (TopologyByExample.UniquelyHomogeneousSpace Empty) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Empty) ∧ (TopologyByExample.OpenOrbitsSpace Empty) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty Empty)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Empty) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Empty) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure Empty)) ∧ (T1Space Empty) ∧ (T2Space Empty) ∧ (CompactSpace Empty) ∧ (PreconnectedSpace Empty) ∧ (TopologicalSpace.MetrizableSpace Empty) ∧ (DiscreteTopology Empty) ∧ (Finite Empty) := ⟨fact62, fact63, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact72, fact73, fact74, fact76, fact77, fact79, fact75, fact82, fact81, fact84, fact86, fact87, fact78, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises55 : Core.studyRow (Empty) = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  Core.mk_realises 8351743 (dec_true fact62) (dec_true fact63) (dec_true fact65) (dec_true fact66) (dec_true fact67) (dec_true fact68) (dec_true fact69) (dec_true fact70) (dec_true fact71) (dec_true fact72) (dec_true fact73) (dec_true fact74) (dec_false fact76) (dec_true fact77) (dec_true fact79) (dec_false fact75) (dec_true fact82) (dec_true fact81) (dec_true fact84) (dec_true fact86) (dec_true fact87) (dec_true fact78) (dec_true fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow55 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8351743 : Nat).testBit i.val) :=
  ⟨(Empty), inferInstance, fact88, realises55⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
