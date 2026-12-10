/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module
public import TopologyByExample.Prelude
public import TopologyByExample.Slices.HomeomorphismGroups.WitnessCore
import TopologyByExample.Slices.HomeomorphismGroups.WitnessShared00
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
public import TopologyByExample.Spaces.HalfOpenInterval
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
public import TopologyByExample.Theorems.OpenProblemSpaceProperties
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
import TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo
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
Generated witness proof shard 05 for explicit study spaces.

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
private noncomputable abbrev sp0 := (Unit) ⊕ (TopologyByExample.RigidDendrite)
private theorem fact0 : TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_compactOpenHomeoGroup
private theorem fact1 : ¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_homogeneous
private theorem fact2 : ¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ fact1 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact3 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact2 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact4 : ¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact1 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact5 : ¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic13 _ _ _ Shared02.fact56 fact1 (fun _ _ ↦ «conditional_rule.open-orbits-connected-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact6 : TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HomeoGroups.halfOpenInterval_hfpp
private theorem fact7 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic11 _ _ fact5 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact8 : TopologyByExample.EmbeddableInRealLine (Set.Ico (0 : ℝ) 1) := TopologyByExample.PolishSpaces.halfOpenInterval_embeddableInRealLine
private theorem fact9 : SecondCountableTopology (Set.Ico (0 : ℝ) 1) :=
  propLogic3 _ _ fact8 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact10 : BaireSpace (Set.Ico (0 : ℝ) 1) :=
  propLogic53 _ _ _ Shared02.fact62 Shared02.fact69 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact11 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1)) :=
  propLogic69 _ _ _ _ _ Shared02.fact56 fact9 fact10 fact1 (fun _ _ _ _ ↦ «conditional_rule.connected-second-countable-baire-countable-dense-homogeneous-implies-homogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact12 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1)) :=
  propLogic10 _ _ fact2 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact13 : ¬(TopologyByExample.FixedPointProperty (Set.Ico (0 : ℝ) 1)) := TopologyByExample.PolishSpaces.halfOpenInterval_not_fixedPointProperty
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition14 : Nonempty (Set.Ico (0 : ℝ) 1) := by
  have h21 : Nonempty (Set.Ico (0 : ℝ) 1) := TopologyByExample.HalfOpenInterval.nonempty
  exact h21
private theorem fact15 : ¬(Subsingleton (Set.Ico (0 : ℝ) 1)) :=
  have _h22 : Nonempty (Set.Ico (0 : ℝ) 1) := condition14
  propLogic11 _ _ fact13 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (Set.Ico (0 : ℝ) 1)))
private theorem fact16 : ¬(DiscreteTopology (Set.Ico (0 : ℝ) 1)) :=
  propLogic12 _ _ _ fact6 fact15 (fun _ _ ↦ «conditional_rule.discrete-hfpp-implies-subsingleton» (X := (Set.Ico (0 : ℝ) 1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition17 : Nonempty Unit := by
  have h26 : Nonempty Unit := inferInstance
  exact h26
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition18 : Nontrivial TopologyByExample.RigidDendrite := by
  have h28 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h28
private theorem fact19 : TopologyByExample.RigidSpace (sp0) :=
  have _h27 : Nonempty Unit := condition17
  have _h29 : Nontrivial TopologyByExample.RigidDendrite := condition18
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact24 Shared03.fact44 Shared03.fact0 Shared03.fact37 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition20 : Nonempty TopologyByExample.RigidDendrite := by
  have h33 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h33
private theorem fact21 : TopologyByExample.FiniteHomeomorphismGroup (sp0) :=
  have _h32 : Nonempty Unit := condition17
  have _h34 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic94 _ _ _ _ _ Shared03.fact7 Shared03.fact11 Shared03.fact48 Shared03.fact58 («conditional_rule.sum-dn-finite-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact22 : TopologyByExample.CountableHomeomorphismGroup (sp0) :=
  have _h37 : Nonempty Unit := condition17
  have _h38 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic57 _ _ _ _ _ Shared03.fact7 Shared03.fact9 Shared03.fact54 Shared03.fact58 («conditional_rule.sum-dn-countable-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact23 : TopologyByExample.AbelianHomeomorphismGroup (sp0) :=
  have _h41 : Nonempty Unit := condition17
  have _h42 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic57 _ _ _ _ _ Shared03.fact7 Shared03.fact1 Shared03.fact38 Shared03.fact58 («conditional_rule.sum-dn-abelian-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact24 : TopologyByExample.TorsionHomeomorphismGroup (sp0) :=
  have _h45 : Nonempty Unit := condition17
  have _h46 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic95 _ _ _ _ _ Shared03.fact7 Shared03.fact23 Shared03.fact49 Shared03.fact58 («conditional_rule.sum-dn-torsion-homeo» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact25 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h49 : Nonempty Unit := condition17
  have _h50 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic57 _ _ _ _ _ Shared03.fact7 Shared03.fact5 Shared03.fact41 Shared03.fact58 («conditional_rule.sum-dn-compact-open» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact26 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h53 : Nonempty Unit := condition17
  have _h54 : Nontrivial TopologyByExample.RigidDendrite := condition18
  propLogic58 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact24 Shared03.fact44 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact27 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic10 _ _ fact26 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact28 : ¬(PreconnectedSpace (sp0)) :=
  have _h60 : Nonempty Unit := condition17
  have _h61 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact29 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact64 («conditional_rule.sum-totally-separated» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact30 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic52 _ _ _ fact28 fact29 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact31 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact26 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact32 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h69 : Nonempty Unit := condition17
  have _h70 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic90 _ _ _ _ Shared03.fact7 Shared03.fact58 Shared03.fact56 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact33 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic59 _ _ _ Shared03.fact61 («conditional_rule.sum-open-orbits» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact34 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h75 : Nonempty Unit := condition17
  have _h76 : Nonempty TopologyByExample.RigidDendrite := condition20
  propLogic61 _ _ _ _ Shared03.fact7 Shared03.fact13 Shared03.fact58 («conditional_rule.sum-dn-hfpp-left» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact35 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic11 _ _ fact33 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact36 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) :=
  have _h81 : Nonempty Unit := condition17
  have _h82 : Nontrivial TopologyByExample.RigidDendrite := condition18
  propLogic96 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact18 Shared03.fact46 Shared03.fact24 Shared03.fact44 Shared03.fact53 («conditional_rule.sum-td-connected-symmetry» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact37 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic10 _ _ fact27 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact38 : T1Space (sp0) :=
  propLogic60 _ _ _ Shared03.fact22 Shared03.fact47 («conditional_rule.sum-t1» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact39 : T2Space (sp0) :=
  propLogic60 _ _ _ Shared03.fact21 Shared03.fact40 («conditional_rule.sum-t2» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact40 : CompactSpace (sp0) :=
  propLogic60 _ _ _ Shared03.fact4 Shared03.fact39 («conditional_rule.sum-compact» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact41 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic60 _ _ _ Shared03.fact14 Shared03.fact60 («conditional_rule.sum-metrizable» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact42 : ¬(DiscreteTopology (sp0)) :=
  propLogic59 _ _ _ Shared03.fact52 («conditional_rule.sum-discrete» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact43 : ¬(Finite (sp0)) :=
  propLogic59 _ _ _ Shared03.fact55 («conditional_rule.sum-finite» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact44 : T0Space (sp0) :=
  propLogic60 _ _ _ Shared03.fact20 Shared03.fact62 («conditional_rule.sum-t0» (X := (Unit)) (Y := (TopologyByExample.RigidDendrite)))
private theorem fact45 : TopologyByExample.AdmitsTopologicalGroupStructure Unit := TopologyByExample.PolishSpaces.admitsTopologicalGroupStructure_of_unique
private theorem fact46 : TopologyByExample.BihomogeneousSpace Unit :=
  propLogic3 _ _ fact45 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (Unit)))
private theorem fact47 : TopologyByExample.HomogeneousSpace Unit :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (Unit)))
private theorem fact48 : TopologyByExample.StronglyTwoHomogeneousSpace Unit :=
  propLogic8 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-strongly-2-homogeneous» (X := (Unit)))
private theorem fact49 : TopologyByExample.UniquelyHomogeneousSpace Unit :=
  propLogic3 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-uniquely-homogeneous» (X := (Unit)))
private theorem fact50 : PreconnectedSpace Unit :=
  propLogic8 _ _ Shared03.fact2 (fun _ ↦ «conditional_rule.fixed-point-property-implies-connected» (X := (Unit)))
private theorem fact51 : Finite Unit :=
  propLogic8 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-finite» (X := (Unit)))
private theorem fact52 : ¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.OpenProblemSpaceProperties.onePointNat_sum_nat_not_compactOpenHomeoGroup
private theorem fact53 : ¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.rigid-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact54 : ¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact55 : ¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic97 _ _ _ Shared02.fact11 («conditional_rule.sum-countable-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact56 : ¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic97 _ _ _ Shared02.fact2 («conditional_rule.sum-abelian-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact57 : ¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ)) :=
  propLogic97 _ _ _ Shared02.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact58 : TopologyByExample.ScatteredSpace (OnePoint ℕ) :=
  propLogic7 _ _ Shared02.fact20 («conditional_rule.one-point-compactification-scattered» (X := (ℕ)))
private theorem fact59 : TotallyDisconnectedSpace (OnePoint ℕ) :=
  propLogic16 _ _ _ fact58 Shared00.fact17 (fun _ _ ↦ «conditional_rule.scattered-t1-implies-totally-disconnected» (X := (OnePoint ℕ)))
private theorem fact60 : ¬(LocallyConnectedSpace (OnePoint ℕ)) :=
  propLogic85 _ _ _ fact59 Shared00.fact3 (fun _ _ ↦ «conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := (OnePoint ℕ)))
private theorem fact61 : LocallyConnectedSpace ℕ :=
  propLogic3 _ _ Shared02.fact0 (fun _ ↦ «conditional_rule.discrete-implies-locally-connected» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty (OnePoint ℕ) := by
  have h131 : Nonempty (OnePoint ℕ) := inferInstance
  exact h131
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition63 : Nonempty ℕ := by
  have h134 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h134
  have h133 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h134
    exact (inferInstance))
  exact h133
private theorem fact64 : ¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h132 : Nonempty (OnePoint ℕ) := condition62
  have _h135 : Nonempty ℕ := condition63
  propLogic98 _ _ _ fact60 fact61 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact65 : ¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic10 _ _ fact64 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact66 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact65 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact67 : ¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact64 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact68 : TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.finitelyManyOrbitsSpace
private theorem fact69 : ¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_openOrbitsSpace
private theorem fact70 : TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.homeomorphismFixedPointProperty
private theorem fact71 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) := TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact72 : TopologyByExample.EmbeddableInRealLine ℕ := TopologyByExample.PolishSpaces.nat_embeddableInRealLine
private theorem fact73 : SecondCountableTopology ℕ :=
  propLogic3 _ _ fact72 (fun _ ↦ «conditional_rule.embeddable-in-real-line-implies-second-countable» (X := (ℕ)))
private theorem fact74 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic99 _ _ _ _ _ _ _ Shared00.fact11 fact73 fact58 Shared00.fact3 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact75 : ¬(Subsingleton (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.subsingleton-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact76 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ)) :=
  propLogic12 _ _ _ fact70 fact75 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact77 : T1Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic21 _ _ _ Shared00.fact17 Shared02.fact24 («conditional_rule.sum-t1» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact78 : T2Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic21 _ _ _ Shared00.fact10 Shared02.fact23 («conditional_rule.sum-t2» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact79 : ¬(CompactSpace (OnePoint ℕ ⊕ ℕ)) :=
  propLogic100 _ _ _ Shared02.fact5 («conditional_rule.sum-compact» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact80 : ¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ)) :=
  have _h158 : Nonempty (OnePoint ℕ) := condition62
  have _h159 : Nonempty ℕ := condition63
  propLogic50 _ («conditional_rule.sum-not-connected» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact81 : TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ) :=
  propLogic21 _ _ _ Shared00.fact12 Shared02.fact16 («conditional_rule.sum-metrizable» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact82 : ¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ)) :=
  propLogic18 _ _ _ Shared00.fact3 («conditional_rule.sum-discrete» (X := (OnePoint ℕ)) (Y := (ℕ)))
private theorem fact83 : ¬(Finite (OnePoint ℕ ⊕ ℕ)) :=
  propLogic11 _ _ fact52 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (OnePoint ℕ ⊕ ℕ)))
private theorem fact84 : T0Space (OnePoint ℕ ⊕ ℕ) :=
  propLogic21 _ _ _ Shared00.fact15 Shared02.fact22 («conditional_rule.sum-t0» (X := (OnePoint ℕ)) (Y := (ℕ)))
-- 00000100001010001101100: half-open-interval
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness14 : (¬(TopologyByExample.RigidSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.CompactOpenHomeoGroup (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.HomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.BihomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (Set.Ico (0 : ℝ) 1))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (Set.Ico (0 : ℝ) 1)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (Set.Ico (0 : ℝ) 1))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (Set.Ico (0 : ℝ) 1))) ∧ (T1Space (Set.Ico (0 : ℝ) 1)) ∧ (T2Space (Set.Ico (0 : ℝ) 1)) ∧ (¬(CompactSpace (Set.Ico (0 : ℝ) 1))) ∧ (PreconnectedSpace (Set.Ico (0 : ℝ) 1)) ∧ (TopologicalSpace.MetrizableSpace (Set.Ico (0 : ℝ) 1)) ∧ (¬(DiscreteTopology (Set.Ico (0 : ℝ) 1))) ∧ (¬(Finite (Set.Ico (0 : ℝ) 1))) := ⟨Shared02.fact63, Shared02.fact59, Shared02.fact57, Shared02.fact52, Shared02.fact68, fact0, fact1, fact2, fact3, fact4, Shared02.fact60, fact5, fact6, fact7, fact11, fact12, Shared02.fact66, Shared02.fact65, Shared02.fact54, Shared02.fact56, Shared02.fact61, fact16, Shared02.fact58⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises14 : Core.studyRow (Set.Ico (0 : ℝ) 1) = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  Core.mk_realises 1774624 (dec_false Shared02.fact63) (dec_false Shared02.fact59) (dec_false Shared02.fact57) (dec_false Shared02.fact52) (dec_false Shared02.fact68) (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true Shared02.fact60) (dec_false fact5) (dec_true fact6) (dec_false fact7) (dec_false fact11) (dec_false fact12) (dec_true Shared02.fact66) (dec_true Shared02.fact65) (dec_false Shared02.fact54) (dec_true Shared02.fact56) (dec_true Shared02.fact61) (dec_false fact16) (dec_false Shared02.fact58)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow14 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1774624 : Nat).testBit i.val) :=
  ⟨(Set.Ico (0 : ℝ) 1), inferInstance, Shared02.fact67, realises14⟩
-- 11111100000010001110100: sum(one-point-space, rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness52 : (TopologyByExample.RigidSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.FiniteHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.TorsionHomeomorphismGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (T1Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (T2Space ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (CompactSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(PreconnectedSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((Unit) ⊕ (TopologyByExample.RigidDendrite))) ∧ (¬(DiscreteTopology ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) ∧ (¬(Finite ((Unit) ⊕ (TopologyByExample.RigidDendrite)))) := ⟨fact19, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact30, fact31, fact32, fact33, fact34, fact35, fact36, fact37, fact38, fact39, fact40, fact28, fact41, fact42, fact43⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises52 : Core.studyRow ((Unit) ⊕ (TopologyByExample.RigidDendrite)) = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  Core.mk_realises 1511487 (dec_true fact19) (dec_true fact21) (dec_true fact22) (dec_true fact23) (dec_true fact24) (dec_true fact25) (dec_false fact26) (dec_false fact27) (dec_false fact30) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true fact34) (dec_false fact35) (dec_false fact36) (dec_false fact37) (dec_true fact38) (dec_true fact39) (dec_true fact40) (dec_false fact28) (dec_true fact41) (dec_false fact42) (dec_false fact43)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow52 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1511487 : Nat).testBit i.val) :=
  ⟨((Unit) ⊕ (TopologyByExample.RigidDendrite)), inferInstance, fact44, realises52⟩
-- 11111111111111111111111: one-point-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness56 : (TopologyByExample.RigidSpace Unit) ∧ (TopologyByExample.FiniteHomeomorphismGroup Unit) ∧ (TopologyByExample.CountableHomeomorphismGroup Unit) ∧ (TopologyByExample.AbelianHomeomorphismGroup Unit) ∧ (TopologyByExample.TorsionHomeomorphismGroup Unit) ∧ (TopologyByExample.CompactOpenHomeoGroup Unit) ∧ (TopologyByExample.HomogeneousSpace Unit) ∧ (TopologyByExample.BihomogeneousSpace Unit) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace Unit) ∧ (TopologyByExample.UniquelyHomogeneousSpace Unit) ∧ (TopologyByExample.FinitelyManyOrbitsSpace Unit) ∧ (TopologyByExample.OpenOrbitsSpace Unit) ∧ (TopologyByExample.HomeomorphismFixedPointProperty Unit) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace Unit) ∧ (TopologyByExample.CountableDenseHomogeneousSpace Unit) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure Unit) ∧ (T1Space Unit) ∧ (T2Space Unit) ∧ (CompactSpace Unit) ∧ (PreconnectedSpace Unit) ∧ (TopologicalSpace.MetrizableSpace Unit) ∧ (DiscreteTopology Unit) ∧ (Finite Unit) := ⟨Shared03.fact0, Shared03.fact11, Shared03.fact9, Shared03.fact1, Shared03.fact23, Shared03.fact5, fact47, fact46, fact48, fact49, Shared03.fact12, Shared03.fact15, Shared03.fact13, Shared03.fact19, Shared03.fact8, fact45, Shared03.fact22, Shared03.fact21, Shared03.fact4, fact50, Shared03.fact14, Shared03.fact7, fact51⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises56 : Core.studyRow (Unit) = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  Core.mk_realises 8388607 (dec_true Shared03.fact0) (dec_true Shared03.fact11) (dec_true Shared03.fact9) (dec_true Shared03.fact1) (dec_true Shared03.fact23) (dec_true Shared03.fact5) (dec_true fact47) (dec_true fact46) (dec_true fact48) (dec_true fact49) (dec_true Shared03.fact12) (dec_true Shared03.fact15) (dec_true Shared03.fact13) (dec_true Shared03.fact19) (dec_true Shared03.fact8) (dec_true fact45) (dec_true Shared03.fact22) (dec_true Shared03.fact21) (dec_true Shared03.fact4) (dec_true fact50) (dec_true Shared03.fact14) (dec_true Shared03.fact7) (dec_true fact51)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow56 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8388607 : Nat).testBit i.val) :=
  ⟨(Unit), inferInstance, Shared03.fact20, realises56⟩
-- 00000000001010001100100: opc-discrete-naturals-plus-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness59 : (¬(TopologyByExample.RigidSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (OnePoint ℕ ⊕ ℕ)) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (OnePoint ℕ ⊕ ℕ))) ∧ (T1Space (OnePoint ℕ ⊕ ℕ)) ∧ (T2Space (OnePoint ℕ ⊕ ℕ)) ∧ (¬(CompactSpace (OnePoint ℕ ⊕ ℕ))) ∧ (¬(PreconnectedSpace (OnePoint ℕ ⊕ ℕ))) ∧ (TopologicalSpace.MetrizableSpace (OnePoint ℕ ⊕ ℕ)) ∧ (¬(DiscreteTopology (OnePoint ℕ ⊕ ℕ))) ∧ (¬(Finite (OnePoint ℕ ⊕ ℕ))) := ⟨fact53, fact54, fact55, fact56, fact57, fact52, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact74, fact76, fact77, fact78, fact79, fact80, fact81, fact82, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises59 : Core.studyRow (OnePoint ℕ ⊕ ℕ) = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  Core.mk_realises 1250304 (dec_false fact53) (dec_false fact54) (dec_false fact55) (dec_false fact56) (dec_false fact57) (dec_false fact52) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_true fact68) (dec_false fact69) (dec_true fact70) (dec_false fact71) (dec_false fact74) (dec_false fact76) (dec_true fact77) (dec_true fact78) (dec_false fact79) (dec_false fact80) (dec_true fact81) (dec_false fact82) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow59 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1250304 : Nat).testBit i.val) :=
  ⟨(OnePoint ℕ ⊕ ℕ), inferInstance, fact84, realises59⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
