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
public import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Spaces.ThomasPlank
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
import TopologyByExample.Theorems.HomeomorphismGroupBoost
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
private noncomputable abbrev sp0 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp1 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic49 _ _ _ Shared02.fact56 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ _ Shared02.fact49 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ _ Shared02.fact48 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ _ Shared02.fact39 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic49 _ _ _ Shared02.fact62 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition5 : Nontrivial TopologyByExample.RigidDendrite := by
  have h12 : Nontrivial TopologyByExample.RigidDendrite := TopologyByExample.RigidDendrite.nontrivial
  exact h12
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition6 : Nonempty ℕ := by
  have h15 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h15
  have h14 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h15
    exact (inferInstance))
  exact h14
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic50 _ _ _ _ _ Shared03.fact58 Shared02.fact65 Shared03.fact55 Shared02.fact43 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic51 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact58 Shared02.fact65 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic12 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp1)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic52 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact79 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic54 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp1)) :=
  propLogic53 _ _ _ Shared03.fact67 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic45 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp1)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic56 _ _ _ _ Shared03.fact58 Shared02.fact65 Shared03.fact70 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic53 _ _ _ Shared03.fact75 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic57 _ _ _ _ Shared03.fact58 Shared02.fact65 Shared03.fact73 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp1)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic58 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact63 Shared02.fact58 Shared03.fact58 Shared02.fact65 Shared03.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic12 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp1)))
private theorem fact22 : T1Space (sp1) :=
  propLogic59 _ _ _ Shared03.fact68 Shared02.fact61 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp1) :=
  propLogic59 _ _ _ Shared03.fact54 Shared02.fact60 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp1)) :=
  propLogic55 _ _ _ Shared02.fact42 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp1) :=
  propLogic59 _ _ _ Shared03.fact74 Shared02.fact53 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp1)) :=
  propLogic55 _ _ _ Shared02.fact38 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp1) :=
  propLogic59 _ _ _ Shared03.fact76 Shared02.fact59 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic0 _ _ Shared02.fact37 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact29 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic32 _ _ _ Shared02.fact37 Shared02.fact38 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty (OnePoint ℕ) := by
  have h73 : Nonempty (OnePoint ℕ) := inferInstance
  exact h73
private theorem fact31 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h72 : Nonempty ℕ := condition6
  have _h74 : Nonempty (OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared02.fact56 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h79 : Nonempty ℕ := condition6
  have _h80 : Nonempty (OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared02.fact48 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h83 : Nonempty ℕ := condition6
  have _h84 : Nonempty (OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared02.fact39 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h87 : Nonempty ℕ := condition6
  have _h88 : Nonempty (OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared02.fact62 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact37 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic12 _ _ fact37 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic12 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h97 : Nonempty ℕ := condition6
  have _h98 : Nonempty (OnePoint ℕ) := condition30
  propLogic92 _ _ _ _ _ Shared02.fact50 fact29 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact43 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h101 : Nonempty ℕ := condition6
  have _h102 : Nonempty (OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared02.fact52 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact45 : Countable (OnePoint ℕ) :=
  propLogic9 _ _ Shared02.fact46 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact46 : Countable (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared02.fact46 fact45 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact47 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h110 : Nonempty ℕ := condition6
  propLogic4 _ _ Shared00.fact21 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic93 _ _ _ fact46 fact47 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic12 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact50 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared02.fact61 Shared00.fact35 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact51 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared02.fact60 Shared00.fact28 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact52 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h120 : Nonempty ℕ := condition6
  have _h121 : Nonempty (OnePoint ℕ) := condition30
  propLogic94 _ _ _ Shared02.fact42 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact53 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h124 : Nonempty ℕ := condition6
  have _h125 : Nonempty (OnePoint ℕ) := condition30
  propLogic94 _ _ _ Shared02.fact45 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared02.fact53 Shared00.fact30 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact55 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact56 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared02.fact59 Shared00.fact33 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact57 : DiscreteTopology (WithDiscreteTopology ℝ) :=
  (by
    let X := WithDiscreteTopology ℝ
    exact (inferInstance))
private theorem fact58 : ¬(Finite (WithDiscreteTopology ℝ)) :=
  have h138 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h138
  have h139 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h138
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h139
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h138
    let h_infinite := h139
    exact (Infinite.not_finite))
private theorem fact59 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact60 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact59 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic95 _ _ fact60 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic3 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ fact63 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ fact62 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ fact59 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic32 _ _ _ fact57 fact58 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic95 _ _ fact67 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact69 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  propLogic96 _ _ fact57 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition70 : Nonempty (WithDiscreteTopology ℝ) := by
  have h161 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h161
  have h162 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h161
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h162
  have h160 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h161
    let h_infinite := h162
    exact (inferInstance))
  exact h160
private theorem fact71 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h163 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic82 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact72 : TopologyByExample.ScatteredSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact57 (fun _ ↦ «conditional_rule.discrete-implies-scattered» (X := (WithDiscreteTopology ℝ)))
private theorem fact73 : T0Space (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.scattered-implies-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact74 : T0Space (sp0) :=
  propLogic9 _ _ fact73 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact75 : ¬(T1Space (sp0)) :=
  have _h173 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic52 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact76 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic3 _ _ _ fact74 fact75 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact77 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp0)))
private theorem fact78 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact71 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact79 : TopologyByExample.AdmitsTopologicalGroupStructure (WithDiscreteTopology ℝ) := TopologyByExample.HomeoGroups.discreteReals_admitsGroup
private theorem fact80 : TopologyByExample.BihomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact81 : TopologyByExample.HomogeneousSpace (WithDiscreteTopology ℝ) :=
  propLogic0 _ _ fact80 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (WithDiscreteTopology ℝ)))
private theorem fact82 : TopologyByExample.FinitelyManyOrbitsSpace (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact81 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact83 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic9 _ _ fact82 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact84 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  have _h189 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic83 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact85 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  propLogic84 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact86 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact84 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact87 : ¬(Countable (WithDiscreteTopology ℝ)) :=
  have h200 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h200
  (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h200
    exact (not_countable))
private theorem fact88 : ¬(∀ S : Set (Set (WithDiscreteTopology ℝ)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  propLogic22 _ _ _ fact57 fact87 (fun h1 _ ↦ «conditional_rule.countable-chain-condition-discrete-implies-countable» (X := (WithDiscreteTopology ℝ)) (h1 := h1))
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace (WithDiscreteTopology ℝ)) :=
  propLogic2 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (WithDiscreteTopology ℝ)))
private theorem fact90 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic95 _ _ fact89 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact91 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic85 _ _ fact90 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact92 : ¬(T2Space (sp0)) :=
  have _h207 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic52 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact93 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic3 _ _ _ fact74 fact92 (fun _ _ ↦ «conditional_rule.t0-admits-group-implies-t2» (X := (sp0)))
private theorem fact94 : CompactSpace (sp0) :=
  propLogic84 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact95 : PreconnectedSpace (sp0) :=
  propLogic84 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact96 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  have _h215 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic52 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact97 : ¬(DiscreteTopology (sp0)) :=
  have _h218 : Nonempty (WithDiscreteTopology ℝ) := condition70
  propLogic52 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact98 : ¬(Finite (sp0)) :=
  propLogic95 _ _ fact58 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
-- 00000100000010001100100: sum(rigid-dendrite, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness9 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (T1Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (T2Space ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.RigidDendrite) ⊕ (ℕ))) ∧ (¬(DiscreteTopology ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.RigidDendrite) ⊕ (ℕ)))) := ⟨fact0, fact1, fact2, fact3, fact4, fact7, fact8, fact9, fact13, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact11, fact25, fact14, fact26⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises9 : Core.studyRow ((TopologyByExample.RigidDendrite) ⊕ (ℕ)) = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  Core.mk_realises 1249312 (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_false fact4) (dec_true fact7) (dec_false fact8) (dec_false fact9) (dec_false fact13) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_true fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact11) (dec_true fact25) (dec_false fact14) (dec_false fact26)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow9 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1249312 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.RigidDendrite) ⊕ (ℕ)), inferInstance, fact27, realises9⟩
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared02.fact56, Shared02.fact49, Shared02.fact48, Shared02.fact39, Shared02.fact62, Shared02.fact43, Shared02.fact50, Shared02.fact41, fact28, fact29, Shared02.fact51, Shared02.fact55, Shared02.fact52, Shared02.fact54, Shared02.fact47, Shared02.fact40, Shared02.fact61, Shared02.fact60, Shared02.fact42, Shared02.fact45, Shared02.fact53, Shared02.fact37, Shared02.fact38⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared02.fact56) (dec_false Shared02.fact49) (dec_false Shared02.fact48) (dec_false Shared02.fact39) (dec_false Shared02.fact62) (dec_true Shared02.fact43) (dec_true Shared02.fact50) (dec_true Shared02.fact41) (dec_true fact28) (dec_false fact29) (dec_true Shared02.fact51) (dec_true Shared02.fact55) (dec_false Shared02.fact52) (dec_true Shared02.fact54) (dec_true Shared02.fact47) (dec_true Shared02.fact40) (dec_true Shared02.fact61) (dec_true Shared02.fact60) (dec_false Shared02.fact42) (dec_false Shared02.fact45) (dec_true Shared02.fact53) (dec_true Shared02.fact37) (dec_false Shared02.fact38)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact59, realises26⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨fact31, fact33, fact34, fact35, fact36, fact32, fact38, fact39, fact40, fact41, fact42, fact37, fact43, fact44, fact48, fact49, fact50, fact51, fact52, fact53, fact54, fact47, fact55⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false fact31) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact32) (dec_false fact38) (dec_false fact39) (dec_false fact40) (dec_false fact41) (dec_true fact42) (dec_false fact37) (dec_false fact43) (dec_false fact44) (dec_false fact48) (dec_false fact49) (dec_true fact50) (dec_true fact51) (dec_false fact52) (dec_false fact53) (dec_true fact54) (dec_false fact47) (dec_false fact55)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, fact56, realises58⟩
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact61, fact64, fact65, fact66, fact68, fact69, fact71, fact76, fact77, fact78, fact83, fact84, fact85, fact86, fact91, fact93, fact75, fact92, fact94, fact95, fact96, fact97, fact98⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact61) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact68) (dec_true fact69) (dec_false fact71) (dec_false fact76) (dec_false fact77) (dec_false fact78) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_false fact86) (dec_true fact91) (dec_false fact93) (dec_false fact75) (dec_false fact92) (dec_true fact94) (dec_true fact95) (dec_false fact96) (dec_false fact97) (dec_false fact98)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact74, realises61⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
