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
public import TopologyByExample.Spaces.AppertSpace
public import TopologyByExample.Spaces.BaireMetricC
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CocountableReals
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffBatch2Spaces
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CauchySequenceCompletion
import TopologyByExample.Theorems.ClosedSetMetricCollapse
public import TopologyByExample.Theorems.CocountableTopology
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
private noncomputable abbrev sp0 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)
private noncomputable abbrev sp1 := (TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)
private noncomputable abbrev sp2 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp3 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)
private noncomputable abbrev sp4 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)
private noncomputable abbrev sp5 := (TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp6 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)
private noncomputable abbrev sp8 := (ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)
private theorem fact0 : TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ) := TopologyByExample.PolishSpaces.baireSpace_admitsTopologicalGroupStructure
private theorem fact1 : TopologyByExample.BihomogeneousSpace (ℕ → ℕ) :=
  propLogic1 _ _ fact0 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ → ℕ)))
private theorem fact2 : TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ) := TopologyByExample.HomeoGroups.baire_stronglyTwoHomogeneous
private theorem fact3 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ)) :=
  propLogic46 _ _ _ fact0 Shared00.fact64 (fun _ _ ↦ «conditional_rule.uniquely-homogeneous-admits-group-implies-compact-open-homeo-group» (X := (ℕ → ℕ)))
private theorem fact4 : TopologicalSpace.IsCompletelyMetrizableSpace ℕ :=
  propLogic14 _ _ Shared03.fact203 (fun _ ↦ «conditional_rule.discrete-implies-completely-metrizable» (X := (ℕ)))
private theorem fact5 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → ℕ) :=
  propLogic4 _ _ fact4 («conditional_rule.countable-power-completely-metrizable» (X := (ℕ)))
private theorem fact6 : ZeroDimensionalSpace (ℕ → ℕ) :=
  propLogic4 _ _ Shared01.fact154 («conditional_rule.countable-power-zero-dimensional» (X := (ℕ)))
private theorem fact7 : TopologyByExample.NowhereLocallyCompactSpace (ℕ → ℕ) :=
  propLogic5 _ _ _ _ Shared03.fact205 («conditional_rule.countable-power-polish-clauses» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition8 : Nonempty (ℕ → ℕ) := by
  have h14 : Nonempty (ℕ → ℕ) := inferInstance
  exact h14
private theorem fact9 : TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ) :=
  have _h15 : Nonempty (ℕ → ℕ) := condition8
  propLogic78 _ _ _ _ _ fact5 Shared00.fact88 fact6 fact7 (fun _ _ _ _ ↦ «conditional_rule.nlc-zero-dim-polish-nonempty-implies-cdh» (X := (ℕ → ℕ)))
private theorem fact10 : ¬(PreconnectedSpace (ℕ → ℕ)) :=
  propLogic3 _ _ Shared01.fact133 («conditional_rule.countable-power-connected» (X := (ℕ)))
private theorem fact11 : ¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert) :=
  propLogic8 _ _ _ Shared03.fact1 Shared03.fact6 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact12 : ¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert) :=
  propLogic13 _ _ fact11 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (TopologyByExample.Appert)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert) :=
  propLogic7 _ _ fact12 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.Appert)))
private theorem fact14 : ¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic79 _ _ _ Shared03.fact21 Shared03.fact6 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact15 : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert :=
  propLogic1 _ _ Shared03.fact0 (fun _ ↦ «conditional_rule.almost-discrete-implies-hfpp» (X := (TopologyByExample.Appert)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert) :=
  propLogic7 _ _ Shared03.fact29 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (TopologyByExample.Appert)))
private theorem fact17 : ¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert) :=
  propLogic49 _ _ _ Shared03.fact16 Shared03.fact6 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (TopologyByExample.Appert)) (h2 := h2))
private theorem fact18 : ¬(Subsingleton TopologyByExample.Appert) :=
  propLogic7 _ _ Shared03.fact6 (fun _ ↦ «conditional_rule.subsingleton-implies-discrete» (X := (TopologyByExample.Appert)))
private theorem fact19 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert) :=
  propLogic45 _ _ _ fact15 fact18 (fun _ _ ↦ «conditional_rule.admits-group-hfpp-implies-subsingleton» (X := (TopologyByExample.Appert)))
private theorem fact20 : ¬(TopologyByExample.RigidSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact70 («conditional_rule.alexandroff-duplicate-rigid» (X := (ℕ → Bool)))
private theorem fact21 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic80 _ _ _ fact20 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact22 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact55 («conditional_rule.alexandroff-duplicate-finite-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact23 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact24 : ¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact52 («conditional_rule.alexandroff-duplicate-countable-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact25 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact24 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact26 : ¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact41 («conditional_rule.alexandroff-duplicate-abelian-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact27 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact26 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact28 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact54 («conditional_rule.alexandroff-duplicate-torsion-homeomorphism-group» (X := (ℕ → Bool)))
private theorem fact29 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic80 _ _ _ fact28 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact30 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) :=
  propLogic81 _ _ _ Shared03.fact108 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact31 : ZeroDimensionalSpace TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.zeroDimensionalSpace
private theorem fact32 : LindelofSpace (ℕ → Bool) :=
  propLogic14 _ _ Shared03.fact69 (fun _ ↦ «conditional_rule.second-countable-implies-lindelof» (X := (ℕ → Bool)))
private theorem fact33 : LindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ fact32 («conditional_rule.alexandroff-duplicate-lindelof» (X := (ℕ → Bool)))
private theorem fact34 : ¬(∀ S : Set (Set TopologyByExample.AlexandroffDuplicateCantor.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.AlexandroffDuplicateCantor.not_countableChainCondition
private theorem fact35 : ¬(HereditarilyLindelofSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.hereditarily-lindelof-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact36 : ¬(PerfectlyNormalSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic42 _ _ _ fact33 fact35 (fun _ _ ↦ «conditional_rule.lindelof-perfectly-normal-implies-hereditarily-lindelof» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact37 : ¬(LocallyConnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic53 _ _ _ fact31 fact36 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-perfectly-normal» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition38 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := by
  have h70 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := TopologyByExample.AlexandroffDuplicateCantor.nonempty
  exact h70
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition39 : Nonempty (TopologyByExample.CocountableTopology ℝ) := by
  have h73 : Uncountable ℝ := TopologyByExample.CocountableReal.uncountable
  let : Uncountable ℝ := h73
  have h72 : Nonempty (TopologyByExample.CocountableTopology ℝ) := (by
    let X := ℝ
    let h_uncountable := h73
    exact (TopologyByExample.CocountableTopology.nonempty))
  exact h72
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h71 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  have _h74 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition39
  propLogic82 _ _ _ fact37 Shared03.fact132 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic13 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact42 : ¬(PreconnectedSpace (sp0)) :=
  have _h80 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  have _h81 : Nonempty (TopologyByExample.CocountableTopology ℝ) := condition39
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact43 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic84 _ _ _ Shared03.fact138 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact44 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact42 fact43 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact45 : ¬(DiscreteTopology TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic31 _ _ Shared03.fact40 («conditional_rule.alexandroff-duplicate-discrete» (X := (ℕ → Bool)))
private theorem fact46 : ¬(DiscreteTopology (sp0)) :=
  propLogic86 _ _ _ fact45 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact47 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact42 fact46 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact48 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic14 _ _ Shared03.fact56 (fun _ ↦ «conditional_rule.alexandroff-duplicate-finitely-many-orbits» (X := (ℕ → Bool)))
private theorem fact49 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic29 _ _ _ fact48 Shared03.fact129 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic87 _ _ _ Shared03.fact73 Shared03.fact40 («conditional_rule.alexandroff-duplicate-open-orbits» (X := (ℕ → Bool)))
private theorem fact51 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic86 _ _ _ fact50 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact52 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic25 _ _ Shared03.fact58 («conditional_rule.alexandroff-duplicate-homeomorphism-fixed-point-property» (X := (ℕ → Bool)))
private theorem fact53 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic88 _ _ _ fact52 Shared03.fact130 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact54 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact51 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact55 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic7 _ _ fact34 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact56 : TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic9 _ _ fact55 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (h1 := h1))
private theorem fact57 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic29 _ _ _ fact56 Shared03.fact124 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact58 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic84 _ _ _ Shared03.fact121 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact59 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact58 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact60 : T1Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ Shared03.fact73 («conditional_rule.alexandroff-duplicate-t1» (X := (ℕ → Bool)))
private theorem fact61 : T1Space (sp0) :=
  propLogic89 _ _ _ fact60 Shared03.fact106 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact62 : ¬(T2Space (sp0)) :=
  propLogic84 _ _ _ Shared03.fact137 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact63 : ¬(CompactSpace (sp0)) :=
  propLogic84 _ _ _ Shared03.fact116 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact64 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic30 _ _ _ fact33 fact55 (fun _ _ ↦ «conditional_rule.lindelof-metrizable-implies-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact65 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic86 _ _ _ fact64 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact66 : ¬(Finite TopologyByExample.AlexandroffDuplicateCantor.Space) :=
  propLogic31 _ _ Shared03.fact53 («conditional_rule.alexandroff-duplicate-finite» (X := (ℕ → Bool)))
private theorem fact67 : ¬(Finite (sp0)) :=
  propLogic86 _ _ _ fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact68 : T0Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ Shared03.fact38 («conditional_rule.alexandroff-duplicate-t0» (X := (ℕ → Bool)))
private theorem fact69 : T0Space (sp0) :=
  propLogic89 _ _ _ fact68 Shared03.fact107 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.CocountableTopology ℝ)))
private theorem fact70 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic80 _ _ _ fact20 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact71 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact72 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact24 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact73 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact26 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact74 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ fact28 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact75 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) :=
  propLogic81 _ _ _ Shared02.fact179 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact76 : TotallySeparatedSpace Bool :=
  propLogic90 _ _ _ Shared02.fact75 Shared02.fact59 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (Bool)) (h2 := h2))
private theorem fact77 : TotallySeparatedSpace (ℕ → Bool) :=
  propLogic4 _ _ fact76 («conditional_rule.countable-power-totally-separated» (X := (Bool)))
private theorem fact78 : TotallySeparatedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ fact77 («conditional_rule.alexandroff-duplicate-totally-separated» (X := (ℕ → Bool)))
private theorem fact79 : TotallyDisconnectedSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic14 _ _ fact78 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition80 : Nontrivial TopologyByExample.RightOrderIntegers := by
  have h158 : Nontrivial TopologyByExample.RightOrderIntegers := inferInstance
  exact h158
private theorem fact81 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h157 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  have _h159 : Nontrivial TopologyByExample.RightOrderIntegers := condition80
  propLogic91 _ _ _ _ _ _ _ _ _ _ _ fact79 Shared02.fact185 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact82 : T0Space (sp1) :=
  propLogic89 _ _ _ fact68 Shared02.fact180 («conditional_rule.sum-t0» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact83 : ¬(T1Space (sp1)) :=
  propLogic84 _ _ _ Shared02.fact181 («conditional_rule.sum-t1» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact84 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ _ fact82 fact83 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.RightOrderIntegers := by
  have h170 : Nonempty TopologyByExample.RightOrderIntegers := inferInstance
  exact h170
private theorem fact86 : ¬(PreconnectedSpace (sp1)) :=
  have _h169 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  have _h171 : Nonempty TopologyByExample.RightOrderIntegers := condition85
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact87 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic84 _ _ _ Shared02.fact202 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact88 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact86 fact87 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact89 : ¬(DiscreteTopology (sp1)) :=
  propLogic86 _ _ _ fact45 («conditional_rule.sum-discrete» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact90 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact86 fact89 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact91 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ fact48 Shared02.fact194 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact92 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic86 _ _ _ fact50 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact93 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic88 _ _ _ fact52 Shared02.fact196 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact94 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic7 _ _ fact92 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact95 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic86 _ _ _ fact55 («conditional_rule.sum-separable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact96 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact95 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact97 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic84 _ _ _ Shared02.fact184 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact98 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact97 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact99 : ¬(T2Space (sp1)) :=
  propLogic84 _ _ _ Shared02.fact197 («conditional_rule.sum-t2» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact100 : ¬(CompactSpace (sp1)) :=
  propLogic84 _ _ _ Shared02.fact178 («conditional_rule.sum-compact» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact101 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic86 _ _ _ fact64 («conditional_rule.sum-metrizable» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact102 : ¬(Finite (sp1)) :=
  propLogic86 _ _ _ fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)) (Y := (TopologyByExample.RightOrderIntegers)))
private theorem fact103 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  propLogic92 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact104 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact105 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact106 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact107 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  propLogic92 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact108 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  propLogic92 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h217 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition110 : Nonempty Unit := by
  have h219 : Nonempty Unit := inferInstance
  exact h219
private theorem fact111 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  have _h218 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  have _h220 : Nonempty Unit := condition110
  propLogic93 _ _ _ Shared00.fact38 Shared00.fact172 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact112 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic13 _ _ fact111 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact113 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic7 _ _ fact112 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact114 : ¬(PreconnectedSpace (sp8)) :=
  have _h228 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  have _h229 : Nonempty Unit := condition110
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact115 : ¬(DiscreteTopology (sp8)) :=
  propLogic94 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact116 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic79 _ _ _ fact114 fact115 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact117 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact34 Shared00.fact170 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact118 : TopologyByExample.OpenOrbitsSpace (sp8) :=
  propLogic95 _ _ _ Shared00.fact40 Shared00.fact174 («conditional_rule.sum-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nontrivial (WithDiscreteTopology ℝ) := by
  have h240 : Nontrivial (WithDiscreteTopology ℝ) := inferInstance
  exact h240
private theorem fact120 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → WithDiscreteTopology ℝ)) :=
  have _h241 : Nontrivial (WithDiscreteTopology ℝ) := condition119
  propLogic96 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (WithDiscreteTopology ℝ)))
private theorem fact121 : TopologyByExample.HomeomorphismFixedPointProperty (sp8) :=
  have _h243 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  have _h244 : Nonempty Unit := condition110
  propLogic97 _ _ _ _ Shared00.fact164 Shared00.fact171 fact120 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact122 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact42 Shared00.fact178 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact123 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic38 _ _ _ Shared00.fact26 Shared00.fact165 (fun _ _ ↦ «conditional_rule.sum-countable-dense-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact124 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic13 _ _ fact112 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact125 : T1Space (sp8) :=
  propLogic95 _ _ _ Shared00.fact46 Shared00.fact181 («conditional_rule.sum-t1» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact126 : T2Space (sp8) :=
  propLogic95 _ _ _ Shared00.fact11 Shared00.fact180 («conditional_rule.sum-t2» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact127 : ¬(CompactSpace (sp8)) :=
  propLogic94 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact128 : TopologicalSpace.MetrizableSpace (sp8) :=
  propLogic95 _ _ _ Shared00.fact39 Shared00.fact173 («conditional_rule.sum-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact129 : ¬(Finite (sp8)) :=
  propLogic94 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact130 : T0Space (sp8) :=
  propLogic95 _ _ _ Shared00.fact44 Shared00.fact179 («conditional_rule.sum-t0» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (Unit)))
private theorem fact131 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic81 _ _ _ fact20 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact132 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact133 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact24 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact134 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact26 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact135 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact28 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact136 : CompactSpace TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ Shared03.fact44 («conditional_rule.alexandroff-duplicate-compact» (X := (ℕ → Bool)))
private theorem fact137 : T2Space TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic33 _ _ Shared03.fact74 («conditional_rule.alexandroff-duplicate-t2» (X := (ℕ → Bool)))
private theorem fact138 : TopologyByExample.CompactOpenHomeoGroup TopologyByExample.AlexandroffDuplicateCantor.Space :=
  propLogic28 _ _ _ fact136 fact137 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition139 : Nontrivial (CofiniteTopology ℕ) := by
  have h282 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h282
  have h281 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h282
    exact (inferInstance))
  exact h281
private theorem fact140 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h283 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h284 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic98 _ _ _ _ _ Shared01.fact112 fact79 Shared01.fact105 fact138 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact141 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h287 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h288 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 fact79 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact142 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ fact141 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition143 : Nonempty (CofiniteTopology ℕ) := by
  have h295 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h295
  have h294 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h295
    exact (inferInstance))
  exact h294
private theorem fact144 : ¬(PreconnectedSpace (sp3)) :=
  have _h296 : Nonempty (CofiniteTopology ℕ) := condition143
  have _h297 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact145 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact146 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic85 _ _ _ fact144 fact145 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact147 : ¬(DiscreteTopology (sp3)) :=
  propLogic84 _ _ _ fact45 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact148 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact144 fact147 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact149 : TopologyByExample.FinitelyManyOrbitsSpace (sp3) :=
  propLogic29 _ _ _ Shared01.fact117 fact48 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact150 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic84 _ _ _ fact50 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact151 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  propLogic88 _ _ _ Shared01.fact118 fact52 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact152 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact150 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact153 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  propLogic84 _ _ _ fact55 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact154 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact153 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact155 : ¬(CompletelyRegularSpace (sp3)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact156 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact155 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp3)))
private theorem fact157 : T1Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact99 fact60 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact158 : ¬(T2Space (sp3)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact159 : CompactSpace (sp3) :=
  propLogic89 _ _ _ Shared01.fact104 fact136 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact160 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic84 _ _ _ fact64 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact161 : ¬(Finite (sp3)) :=
  propLogic84 _ _ _ fact66 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact162 : T0Space (sp3) :=
  propLogic89 _ _ _ Shared01.fact100 fact68 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact163 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic81 _ _ _ Shared03.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact164 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared03.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact165 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact166 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared03.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact167 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic81 _ _ _ Shared03.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty TopologyByExample.Appert := by
  have h346 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h346
private theorem fact169 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h345 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h347 : Nonempty TopologyByExample.Appert := condition168
  propLogic98 _ _ _ _ _ Shared01.fact112 Shared03.fact18 Shared01.fact105 Shared03.fact13 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact170 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h350 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h351 : Nonempty TopologyByExample.Appert := condition168
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 Shared03.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact171 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact170 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact172 : ¬(PreconnectedSpace (sp7)) :=
  have _h357 : Nonempty (CofiniteTopology ℕ) := condition143
  have _h358 : Nonempty TopologyByExample.Appert := condition168
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact173 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact174 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact172 fact173 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact175 : ¬(DiscreteTopology (sp7)) :=
  propLogic84 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact176 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact172 fact175 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact177 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic29 _ _ _ Shared01.fact117 Shared03.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact178 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic84 _ _ _ Shared03.fact29 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact179 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  have _h372 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h373 : Nonempty TopologyByExample.Appert := condition168
  propLogic100 _ _ _ _ Shared01.fact112 Shared03.fact18 fact15 («conditional_rule.sum-ctd-hfpp-right» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact180 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic7 _ _ fact178 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact181 : TopologicalSpace.SeparableSpace TopologyByExample.Appert :=
  propLogic1 _ _ Shared03.fact16 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.Appert)))
private theorem fact182 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  have _h380 : Nontrivial (CofiniteTopology ℕ) := condition139
  have _h381 : Nonempty TopologyByExample.Appert := condition168
  propLogic101 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact122 fact181 Shared01.fact112 Shared03.fact18 fact17 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact183 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact184 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact183 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact185 : T1Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact99 Shared03.fact4 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact186 : ¬(T2Space (sp7)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact187 : ¬(CompactSpace (sp7)) :=
  propLogic84 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact188 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic84 _ _ _ Shared03.fact28 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact189 : ¬(Finite (sp7)) :=
  propLogic84 _ _ _ Shared03.fact8 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact190 : T0Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact100 Shared03.fact32 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.Appert)))
private theorem fact191 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic102 _ _ _ fact20 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact192 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact193 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ fact24 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact194 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ fact26 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact195 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic102 _ _ _ fact28 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition196 : Nontrivial TopologyByExample.FourPointCrown := by
  have h410 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h410
private theorem fact197 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h411 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h412 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic103 _ _ _ _ _ Shared03.fact169 fact79 Shared03.fact163 fact138 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact198 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h415 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h416 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 fact79 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact199 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared03.fact164 fact68 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact200 : ¬(T1Space (sp2)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact201 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ _ fact199 fact200 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition202 : Nonempty TopologyByExample.FourPointCrown := by
  have h426 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h426
private theorem fact203 : ¬(PreconnectedSpace (sp2)) :=
  have _h427 : Nonempty TopologyByExample.FourPointCrown := condition202
  have _h428 : Nonempty TopologyByExample.AlexandroffDuplicateCantor.Space := condition38
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact204 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact205 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact203 fact204 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact206 : ¬(DiscreteTopology (sp2)) :=
  propLogic105 _ _ _ fact45 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact207 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact203 fact206 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact208 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic38 _ _ _ Shared03.fact175 fact48 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact209 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic105 _ _ _ fact50 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact210 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic106 _ _ _ Shared03.fact176 fact52 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact211 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact209 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact212 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic105 _ _ _ fact55 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact213 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic9 _ _ fact212 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact214 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact215 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic13 _ _ fact214 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact216 : ¬(T2Space (sp2)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact217 : CompactSpace (sp2) :=
  propLogic95 _ _ _ Shared03.fact162 fact136 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact218 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic105 _ _ _ fact64 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact219 : ¬(Finite (sp2)) :=
  propLogic105 _ _ _ fact66 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.AlexandroffDuplicateCantor.Space)))
private theorem fact220 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic102 _ _ _ Shared03.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact221 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact222 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact223 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared03.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact224 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ Shared03.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact225 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h472 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h473 : Nonempty TopologyByExample.Appert := condition168
  propLogic103 _ _ _ _ _ Shared03.fact169 Shared03.fact18 Shared03.fact163 Shared03.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact226 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h476 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h477 : Nonempty TopologyByExample.Appert := condition168
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared03.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact227 : T0Space (sp6) :=
  propLogic95 _ _ _ Shared03.fact164 Shared03.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact228 : ¬(T1Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact229 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact227 fact228 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
private theorem fact230 : ¬(PreconnectedSpace (sp6)) :=
  have _h487 : Nonempty TopologyByExample.FourPointCrown := condition202
  have _h488 : Nonempty TopologyByExample.Appert := condition168
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact231 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact232 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact230 fact231 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact233 : ¬(DiscreteTopology (sp6)) :=
  propLogic105 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact234 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact230 fact233 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact235 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared03.fact175 Shared03.fact22 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact236 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact237 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h502 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h503 : Nonempty TopologyByExample.Appert := condition168
  propLogic100 _ _ _ _ Shared03.fact169 Shared03.fact18 fact15 («conditional_rule.sum-ctd-hfpp-right» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact238 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact236 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact239 : TopologicalSpace.SeparableSpace TopologyByExample.FourPointCrown :=
  propLogic1 _ _ Shared03.fact180 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.FourPointCrown)))
private theorem fact240 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  have _h510 : Nontrivial TopologyByExample.FourPointCrown := condition196
  have _h511 : Nonempty TopologyByExample.Appert := condition168
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ fact239 fact181 Shared03.fact169 Shared03.fact18 fact17 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact241 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact242 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact241 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact243 : ¬(T2Space (sp6)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact244 : ¬(CompactSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact245 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic105 _ _ _ Shared03.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact246 : ¬(Finite (sp6)) :=
  propLogic105 _ _ _ Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.Appert)))
private theorem fact247 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  propLogic102 _ _ _ Shared03.fact31 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact248 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared03.fact24 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact249 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared03.fact23 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact250 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared03.fact9 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact251 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  propLogic102 _ _ _ Shared03.fact33 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition252 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h536 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h536
private theorem fact253 : TopologyByExample.CompactOpenHomeoGroup (sp5) :=
  have _h537 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h538 : Nonempty TopologyByExample.Appert := condition168
  propLogic103 _ _ _ _ _ Shared00.fact192 Shared03.fact18 Shared00.fact189 Shared03.fact13 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact254 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  have _h541 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h542 : Nonempty TopologyByExample.Appert := condition168
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact192 Shared03.fact18 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact255 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact254 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition256 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h548 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h548
private theorem fact257 : ¬(PreconnectedSpace (sp5)) :=
  have _h549 : Nonempty TopologyByExample.OpenRigidDendrite := condition256
  have _h550 : Nonempty TopologyByExample.Appert := condition168
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact258 : ¬(TotallySeparatedSpace (sp5)) :=
  propLogic94 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact259 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic85 _ _ _ fact257 fact258 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp5)) (h2 := h2))
private theorem fact260 : ¬(DiscreteTopology (sp5)) :=
  propLogic105 _ _ _ Shared03.fact6 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact261 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact257 fact260 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact262 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  have _h560 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h561 : Nonempty TopologyByExample.Appert := condition168
  propLogic108 _ _ _ _ Shared00.fact192 Shared03.fact18 Shared00.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact263 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact29 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact264 : TopologyByExample.HomeomorphismFixedPointProperty (sp5) :=
  have _h566 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h567 : Nonempty TopologyByExample.Appert := condition168
  propLogic100 _ _ _ _ Shared00.fact192 Shared03.fact18 Shared00.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact265 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact263 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact266 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  have _h572 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h573 : Nonempty TopologyByExample.Appert := condition168
  propLogic107 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact198 fact181 Shared00.fact192 Shared03.fact18 fact17 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact267 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact255 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact268 : T1Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact194 Shared03.fact4 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact269 : T2Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact193 Shared03.fact3 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact270 : ¬(CompactSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact12 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact271 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  propLogic105 _ _ _ Shared03.fact28 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact272 : ¬(Finite (sp5)) :=
  propLogic105 _ _ _ Shared03.fact8 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact273 : T0Space (sp5) :=
  propLogic95 _ _ _ Shared00.fact213 Shared03.fact32 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (TopologyByExample.Appert)))
private theorem fact274 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  propLogic81 _ _ _ Shared00.fact41 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact275 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ Shared00.fact33 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact276 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ Shared00.fact27 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ Shared00.fact1 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact278 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  propLogic81 _ _ _ Shared00.fact47 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact279 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  propLogic81 _ _ _ Shared00.fact18 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact280 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  have _h602 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h603 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact192 Shared00.fact50 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact281 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact280 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact282 : ¬(PreconnectedSpace (sp4)) :=
  have _h609 : Nonempty TopologyByExample.OpenRigidDendrite := condition256
  have _h610 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact283 : ¬(TotallySeparatedSpace (sp4)) :=
  propLogic86 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact284 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic85 _ _ _ fact282 fact283 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp4)) (h2 := h2))
private theorem fact285 : ¬(DiscreteTopology (sp4)) :=
  propLogic84 _ _ _ Shared00.fact28 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact286 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact282 fact285 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact287 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp4)) :=
  have _h620 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h621 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  propLogic108 _ _ _ _ Shared00.fact192 Shared00.fact50 Shared00.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact288 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic86 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact289 : TopologyByExample.HomeomorphismFixedPointProperty (sp4) :=
  have _h626 : Nontrivial TopologyByExample.OpenRigidDendrite := condition252
  have _h627 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition109
  propLogic100 _ _ _ _ Shared00.fact192 Shared00.fact50 Shared00.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact290 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact288 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact291 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  propLogic84 _ _ _ Shared00.fact25 («conditional_rule.sum-separable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact292 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact291 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact293 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact281 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact294 : T1Space (sp4) :=
  propLogic89 _ _ _ Shared00.fact194 Shared00.fact46 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact295 : T2Space (sp4) :=
  propLogic89 _ _ _ Shared00.fact193 Shared00.fact11 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact296 : ¬(CompactSpace (sp4)) :=
  propLogic84 _ _ _ Shared00.fact8 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact297 : TopologicalSpace.MetrizableSpace (sp4) :=
  propLogic89 _ _ _ Shared00.fact211 Shared00.fact39 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact298 : ¬(Finite (sp4)) :=
  propLogic84 _ _ _ Shared00.fact32 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
private theorem fact299 : T0Space (sp4) :=
  propLogic89 _ _ _ Shared00.fact213 Shared00.fact44 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → WithDiscreteTopology ℝ)))
-- 00000011101101111100100: baire-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness5 : (¬(TopologyByExample.RigidSpace (ℕ → ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → ℕ))) ∧ (TopologyByExample.HomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.BihomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ → ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ → ℕ)) ∧ (TopologyByExample.OpenOrbitsSpace (ℕ → ℕ)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ → ℕ))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (ℕ → ℕ)) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure (ℕ → ℕ)) ∧ (T1Space (ℕ → ℕ)) ∧ (T2Space (ℕ → ℕ)) ∧ (¬(CompactSpace (ℕ → ℕ))) ∧ (¬(PreconnectedSpace (ℕ → ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ → ℕ)) ∧ (¬(DiscreteTopology (ℕ → ℕ))) ∧ (¬(Finite (ℕ → ℕ))) := ⟨Shared00.fact82, Shared00.fact75, Shared00.fact73, Shared00.fact61, Shared00.fact74, Shared00.fact64, Shared00.fact71, fact1, fact2, fact3, Shared00.fact76, Shared00.fact81, Shared00.fact78, Shared00.fact53, fact9, fact0, Shared00.fact91, Shared00.fact92, Shared00.fact63, fact10, Shared00.fact80, Shared00.fact60, Shared00.fact72⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises5 : Core.studyRow (ℕ → ℕ) = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  Core.mk_realises 1306048 (dec_false Shared00.fact82) (dec_false Shared00.fact75) (dec_false Shared00.fact73) (dec_false Shared00.fact61) (dec_false Shared00.fact74) (dec_false Shared00.fact64) (dec_true Shared00.fact71) (dec_true fact1) (dec_true fact2) (dec_false fact3) (dec_true Shared00.fact76) (dec_true Shared00.fact81) (dec_false Shared00.fact78) (dec_true Shared00.fact53) (dec_true fact9) (dec_true fact0) (dec_true Shared00.fact91) (dec_true Shared00.fact92) (dec_false Shared00.fact63) (dec_false fact10) (dec_true Shared00.fact80) (dec_false Shared00.fact60) (dec_false Shared00.fact72)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow5 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1306048 : Nat).testBit i.val) :=
  ⟨(ℕ → ℕ), inferInstance, Shared00.fact57, realises5⟩
-- 00000100001010001100000: appert-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(TopologyByExample.RigidSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup TopologyByExample.Appert)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Appert)) ∧ (TopologyByExample.CompactOpenHomeoGroup TopologyByExample.Appert) ∧ (¬(TopologyByExample.HomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.BihomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Appert)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Appert) ∧ (¬(TopologyByExample.OpenOrbitsSpace TopologyByExample.Appert)) ∧ (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Appert) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace TopologyByExample.Appert)) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure TopologyByExample.Appert)) ∧ (T1Space TopologyByExample.Appert) ∧ (T2Space TopologyByExample.Appert) ∧ (¬(CompactSpace TopologyByExample.Appert)) ∧ (¬(PreconnectedSpace TopologyByExample.Appert)) ∧ (¬(TopologicalSpace.MetrizableSpace TopologyByExample.Appert)) ∧ (¬(DiscreteTopology TopologyByExample.Appert)) ∧ (¬(Finite TopologyByExample.Appert)) := ⟨Shared03.fact31, Shared03.fact24, Shared03.fact23, Shared03.fact9, Shared03.fact33, Shared03.fact13, fact11, fact12, fact13, fact14, Shared03.fact22, Shared03.fact29, fact15, fact16, fact17, fact19, Shared03.fact4, Shared03.fact3, Shared03.fact12, Shared03.fact21, Shared03.fact28, Shared03.fact6, Shared03.fact8⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow (TopologyByExample.Appert) = (fun i ↦ (201760 : Nat).testBit i.val) :=
  Core.mk_realises 201760 (dec_false Shared03.fact31) (dec_false Shared03.fact24) (dec_false Shared03.fact23) (dec_false Shared03.fact9) (dec_false Shared03.fact33) (dec_true Shared03.fact13) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_true Shared03.fact22) (dec_false Shared03.fact29) (dec_true fact15) (dec_false fact16) (dec_false fact17) (dec_false fact19) (dec_true Shared03.fact4) (dec_true Shared03.fact3) (dec_false Shared03.fact12) (dec_false Shared03.fact21) (dec_false Shared03.fact28) (dec_false Shared03.fact6) (dec_false Shared03.fact8)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (201760 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.Appert), inferInstance, Shared03.fact32, realises85⟩
-- 00000000001000101000000: sum(alexandroff-duplicate-cantor, cocountable-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness113 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)))) := ⟨fact21, fact23, fact25, fact27, fact29, fact30, fact40, fact41, fact44, fact47, fact49, fact51, fact53, fact54, fact57, fact59, fact61, fact62, fact63, fact42, fact65, fact46, fact67⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises113 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)) = (fun i ↦ (82944 : Nat).testBit i.val) :=
  Core.mk_realises 82944 (dec_false fact21) (dec_false fact23) (dec_false fact25) (dec_false fact27) (dec_false fact29) (dec_false fact30) (dec_false fact40) (dec_false fact41) (dec_false fact44) (dec_false fact47) (dec_true fact49) (dec_false fact51) (dec_false fact53) (dec_false fact54) (dec_true fact57) (dec_false fact59) (dec_true fact61) (dec_false fact62) (dec_false fact63) (dec_false fact42) (dec_false fact65) (dec_false fact46) (dec_false fact67)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow113 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (82944 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.CocountableTopology ℝ)), inferInstance, fact69, realises113⟩
-- 00000000001000100000000: sum(alexandroff-duplicate-cantor, right-order-integers)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness114 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T1Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(T2Space ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(CompactSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(DiscreteTopology ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) ∧ (¬(Finite ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)))) := ⟨fact70, fact71, fact72, fact73, fact74, fact75, fact81, fact84, fact88, fact90, fact91, fact92, fact93, fact94, fact96, fact98, fact83, fact99, fact100, fact86, fact101, fact89, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises114 : Core.studyRow ((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)) = (fun i ↦ (17408 : Nat).testBit i.val) :=
  Core.mk_realises 17408 (dec_false fact70) (dec_false fact71) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact81) (dec_false fact84) (dec_false fact88) (dec_false fact90) (dec_true fact91) (dec_false fact92) (dec_false fact93) (dec_false fact94) (dec_true fact96) (dec_false fact98) (dec_false fact83) (dec_false fact99) (dec_false fact100) (dec_false fact86) (dec_false fact101) (dec_false fact89) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow114 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.AlexandroffDuplicateCantor.Space) ⊕ (TopologyByExample.RightOrderIntegers)), inferInstance, fact82, realises114⟩
-- 00000000001111101100100: sum(baire-metric-c, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness118 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)))) := ⟨fact103, fact104, fact105, fact106, fact107, fact108, fact111, fact112, fact113, fact116, fact117, fact118, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact114, fact128, fact115, fact129⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises118 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)) = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  Core.mk_realises 1276928 (dec_false fact103) (dec_false fact104) (dec_false fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact116) (dec_true fact117) (dec_true fact118) (dec_true fact121) (dec_true fact122) (dec_true fact123) (dec_false fact124) (dec_true fact125) (dec_true fact126) (dec_false fact127) (dec_false fact114) (dec_true fact128) (dec_false fact115) (dec_false fact129)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow118 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1276928 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) ⊕ (Unit)), inferInstance, fact130, realises118⟩
-- 00000100001000101010000: sum(cofinite-naturals, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness134 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact131, fact132, fact133, fact134, fact135, fact140, fact141, fact142, fact146, fact148, fact149, fact150, fact151, fact152, fact154, fact156, fact157, fact158, fact159, fact144, fact160, fact147, fact161⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises134 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (345120 : Nat).testBit i.val) :=
  Core.mk_realises 345120 (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact146) (dec_false fact148) (dec_true fact149) (dec_false fact150) (dec_false fact151) (dec_false fact152) (dec_true fact154) (dec_false fact156) (dec_true fact157) (dec_false fact158) (dec_true fact159) (dec_false fact144) (dec_false fact160) (dec_false fact147) (dec_false fact161)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow134 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (345120 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact162, realises134⟩
-- 00000100001010001000000: sum(cofinite-naturals, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)))) := ⟨fact163, fact164, fact165, fact166, fact167, fact169, fact170, fact171, fact174, fact176, fact177, fact178, fact179, fact180, fact182, fact184, fact185, fact186, fact187, fact172, fact188, fact175, fact189⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (70688 : Nat).testBit i.val) :=
  Core.mk_realises 70688 (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact174) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact182) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact172) (dec_false fact188) (dec_false fact175) (dec_false fact189)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (70688 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.Appert)), inferInstance, fact190, realises135⟩
-- 00000100001000100010000: sum(four-point-crown, alexandroff-duplicate-cantor)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness160 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)))) := ⟨fact191, fact192, fact193, fact194, fact195, fact197, fact198, fact201, fact205, fact207, fact208, fact209, fact210, fact211, fact213, fact215, fact200, fact216, fact217, fact203, fact218, fact206, fact219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises160 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)) = (fun i ↦ (279584 : Nat).testBit i.val) :=
  Core.mk_realises 279584 (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_true fact197) (dec_false fact198) (dec_false fact201) (dec_false fact205) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact213) (dec_false fact215) (dec_false fact200) (dec_false fact216) (dec_true fact217) (dec_false fact203) (dec_false fact218) (dec_false fact206) (dec_false fact219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow160 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (279584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.AlexandroffDuplicateCantor.Space)), inferInstance, fact199, realises160⟩
-- 00000100001010000000000: sum(four-point-crown, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness161 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)))) := ⟨fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact229, fact232, fact234, fact235, fact236, fact237, fact238, fact240, fact242, fact228, fact243, fact244, fact230, fact245, fact233, fact246⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises161 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (5152 : Nat).testBit i.val) :=
  Core.mk_realises 5152 (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_false fact229) (dec_false fact232) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_true fact237) (dec_false fact238) (dec_false fact240) (dec_false fact242) (dec_false fact228) (dec_false fact243) (dec_false fact244) (dec_false fact230) (dec_false fact245) (dec_false fact233) (dec_false fact246)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow161 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5152 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.Appert)), inferInstance, fact227, realises161⟩
-- 00000100000010001100000: sum(open-rigid-dendrite, appert-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness175 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)))) := ⟨fact247, fact248, fact249, fact250, fact251, fact253, fact254, fact255, fact259, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact257, fact271, fact260, fact272⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises175 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)) = (fun i ↦ (200736 : Nat).testBit i.val) :=
  Core.mk_realises 200736 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact259) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_true fact269) (dec_false fact270) (dec_false fact257) (dec_false fact271) (dec_false fact260) (dec_false fact272)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow175 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200736 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (TopologyByExample.Appert)), inferInstance, fact273, realises175⟩
-- 00000000000010101100100: sum(open-rigid-dendrite, baire-metric-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness176 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)))) := ⟨fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact284, fact286, fact287, fact288, fact289, fact290, fact292, fact293, fact294, fact295, fact296, fact282, fact297, fact285, fact298⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises176 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)) = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  Core.mk_realises 1265664 (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact284) (dec_false fact286) (dec_false fact287) (dec_false fact288) (dec_true fact289) (dec_false fact290) (dec_true fact292) (dec_false fact293) (dec_true fact294) (dec_true fact295) (dec_false fact296) (dec_false fact282) (dec_true fact297) (dec_false fact285) (dec_false fact298)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow176 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265664 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → WithDiscreteTopology ℝ)), inferInstance, fact299, realises176⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
