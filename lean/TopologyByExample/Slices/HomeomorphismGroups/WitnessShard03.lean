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
public import TopologyByExample.Operators.CofiniteRefinement
import TopologyByExample.Operators.CountablePower
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Operators.PointwiseFunctionSpace
import TopologyByExample.Operators.Product
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Operators.SmythPowerdomain.Basic
import TopologyByExample.Operators.SmythPowerdomain.Rat
import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.GapGrid
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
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
import TopologyByExample.Theorems.MediumCluster10MainClosures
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
private noncomputable abbrev sp0 := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)
private noncomputable abbrev sp1 := (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)
private noncomputable abbrev sp2 := TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X
private noncomputable abbrev sp3 := (TopologyByExample.RigidDendrite) ⊕ (ℕ)
private theorem fact0 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic52 _ _ _ Shared02.fact55 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact1 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic52 _ _ _ Shared02.fact48 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact2 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic52 _ _ _ Shared02.fact47 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact3 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic52 _ _ _ Shared02.fact38 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact4 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic52 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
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
private theorem fact7 : TopologyByExample.CompactOpenHomeoGroup (sp3) :=
  have _h13 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h16 : Nonempty ℕ := condition6
  propLogic92 _ _ _ _ _ Shared02.fact73 Shared02.fact64 Shared02.fact70 Shared02.fact42 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact8 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h19 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h20 : Nonempty ℕ := condition6
  propLogic93 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact73 Shared02.fact64 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact9 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic10 _ _ fact8 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition10 : Nonempty TopologyByExample.RigidDendrite := by
  have h26 : Nonempty TopologyByExample.RigidDendrite := (let _ := TopologyByExample.RigidDendrite.nontrivial; inferInstance)
  exact h26
private theorem fact11 : ¬(PreconnectedSpace (sp3)) :=
  have _h27 : Nonempty TopologyByExample.RigidDendrite := condition10
  have _h28 : Nonempty ℕ := condition6
  propLogic56 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact12 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic61 _ _ _ Shared02.fact94 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact13 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic58 _ _ _ fact11 fact12 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact14 : ¬(DiscreteTopology (sp3)) :=
  propLogic61 _ _ _ Shared02.fact82 («conditional_rule.sum-discrete» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact15 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic49 _ _ _ fact11 fact14 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact16 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h38 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h39 : Nonempty ℕ := condition6
  propLogic59 _ _ _ _ Shared02.fact73 Shared02.fact64 Shared02.fact85 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact17 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic61 _ _ _ Shared02.fact90 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact18 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h44 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h45 : Nonempty ℕ := condition6
  propLogic60 _ _ _ _ Shared02.fact73 Shared02.fact64 Shared02.fact88 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact19 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact17 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h50 : Nontrivial TopologyByExample.RigidDendrite := condition5
  have _h51 : Nonempty ℕ := condition6
  propLogic94 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact78 Shared02.fact57 Shared02.fact73 Shared02.fact64 Shared02.fact79 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic10 _ _ fact9 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact22 : T1Space (sp3) :=
  propLogic53 _ _ _ Shared02.fact83 Shared02.fact60 («conditional_rule.sum-t1» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact23 : T2Space (sp3) :=
  propLogic53 _ _ _ Shared02.fact69 Shared02.fact59 («conditional_rule.sum-t2» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact24 : ¬(CompactSpace (sp3)) :=
  propLogic82 _ _ _ Shared02.fact41 («conditional_rule.sum-compact» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact25 : TopologicalSpace.MetrizableSpace (sp3) :=
  propLogic53 _ _ _ Shared02.fact89 Shared02.fact52 («conditional_rule.sum-metrizable» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact26 : ¬(Finite (sp3)) :=
  propLogic82 _ _ _ Shared02.fact37 («conditional_rule.sum-finite» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact27 : T0Space (sp3) :=
  propLogic53 _ _ _ Shared02.fact91 Shared02.fact58 («conditional_rule.sum-t0» (X := (TopologyByExample.RigidDendrite)) (Y := (ℕ)))
private theorem fact28 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic3 _ _ Shared02.fact36 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
private theorem fact29 : ¬(TopologyByExample.UniquelyHomogeneousSpace ℕ) :=
  propLogic16 _ _ _ Shared02.fact36 Shared02.fact37 (fun _ _ ↦ «conditional_rule.discrete-uniquely-homogeneous-implies-finite» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty (OnePoint ℕ) := by
  have h73 : Nonempty (OnePoint ℕ) := inferInstance
  exact h73
private theorem fact31 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h72 : Nonempty ℕ := condition6
  have _h74 : Nonempty (OnePoint ℕ) := condition30
  propLogic98 _ _ _ Shared02.fact55 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact34 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h79 : Nonempty ℕ := condition6
  have _h80 : Nonempty (OnePoint ℕ) := condition30
  propLogic98 _ _ _ Shared02.fact47 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact35 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h83 : Nonempty ℕ := condition6
  have _h84 : Nonempty (OnePoint ℕ) := condition30
  propLogic98 _ _ _ Shared02.fact38 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact36 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h87 : Nonempty ℕ := condition6
  have _h88 : Nonempty (OnePoint ℕ) := condition30
  propLogic98 _ _ _ Shared02.fact61 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact37 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact38 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact37 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact39 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact38 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact40 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact39 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact41 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h97 : Nonempty ℕ := condition6
  have _h98 : Nonempty (OnePoint ℕ) := condition30
  propLogic105 _ _ _ _ _ Shared02.fact49 fact29 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact42 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact43 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h101 : Nonempty ℕ := condition6
  have _h102 : Nonempty (OnePoint ℕ) := condition30
  propLogic98 _ _ _ Shared02.fact51 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact45 : Countable (OnePoint ℕ) :=
  propLogic4 _ _ Shared02.fact45 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact46 : Countable (ℕ × OnePoint ℕ) :=
  propLogic30 _ _ _ Shared02.fact45 fact45 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact47 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h110 : Nonempty ℕ := condition6
  propLogic1 _ _ Shared00.fact3 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact48 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic77 _ _ _ fact46 fact47 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact49 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic10 _ _ fact39 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact50 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic30 _ _ _ Shared02.fact60 Shared00.fact13 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact51 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic30 _ _ _ Shared02.fact59 Shared00.fact15 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact52 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h120 : Nonempty ℕ := condition6
  have _h121 : Nonempty (OnePoint ℕ) := condition30
  propLogic106 _ _ _ Shared02.fact41 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact53 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h124 : Nonempty ℕ := condition6
  have _h125 : Nonempty (OnePoint ℕ) := condition30
  propLogic106 _ _ _ Shared02.fact44 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact54 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic30 _ _ _ Shared02.fact52 Shared00.fact6 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact55 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact32 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact56 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic30 _ _ _ Shared02.fact58 Shared00.fact9 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact57 : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.unique
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact58 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := by
  have h137 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X)
  have h136 : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := propLogic5 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact57 h137
  exact h136
private theorem fact59 : ¬(TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.MediumCluster10.gapGrid_not_anticompactSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact60 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := by
  have h139 : (Finite TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Finite TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.finite-implies-anticompact» (X := X) : TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X)
  have h138 : ¬(Finite TopologyByExample.Spaces.GapGrid.X) := propLogic7 (TopologyByExample.AnticompactSpace TopologyByExample.Spaces.GapGrid.X) (Finite TopologyByExample.Spaces.GapGrid.X) fact59 h139
  exact h138
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact61 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h140 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (Finite TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.homogeneous-finite-homeo-implies-finite» (X := X) : Finite TopologyByExample.Spaces.GapGrid.X)
  have h135 : ¬(TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic9 (Finite TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact58 fact60 h140
  exact h135
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact62 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h141 : (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.rigid-implies-finite-homeomorphism-group» (X := X) : TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)
  have h134 : ¬(TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) := propLogic7 (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact61 h141
  exact h134
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact63 : ¬(TopologyByExample.RigidSpace (sp2)) := by
  have h142 : (((TopologyByExample.RigidSpace (sp2)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-rigid» (X := X) : ((TopologyByExample.RigidSpace (sp2)) → (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X)))
  have h133 : ¬(TopologyByExample.RigidSpace (sp2)) := propLogic89 (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace TopologyByExample.Spaces.GapGrid.X) fact62 h142
  exact h133
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := by
  have h144 : (((TopologyByExample.FiniteHomeomorphismGroup (sp2)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite-homeomorphism-group» (X := X) : ((TopologyByExample.FiniteHomeomorphismGroup (sp2)) → (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h143 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) := propLogic89 (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact61 h144
  exact h143
private theorem fact65 : Countable TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact66 : Countable (sp2) := by
  have h147 : ((Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-countable» (X := X) : (Countable (sp2)) ↔ (Countable TopologyByExample.Spaces.GapGrid.X))
  have h146 : Countable (sp2) := propLogic4 (Countable (sp2)) (Countable TopologyByExample.Spaces.GapGrid.X) fact65 h147
  exact h146
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact67 : TopologyByExample.HomogeneousSpace (sp2) := by
  have h150 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp2))
  have h149 : TopologyByExample.HomogeneousSpace (sp2) := propLogic5 (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact58 h150
  exact h149
private theorem fact68 : TopologyByExample.AbelianHomeomorphismGroup (sp2) := TopologyByExample.Spaces.GapGrid.refined_abelian
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact69 : TopologyByExample.UniquelyHomogeneousSpace (sp2) := by
  have h151 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.homogeneous-abelian-homeo-implies-uniquely-homogeneous» (X := X) : TopologyByExample.UniquelyHomogeneousSpace (sp2))
  have h148 : TopologyByExample.UniquelyHomogeneousSpace (sp2) := propLogic30 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact67 fact68 h151
  exact h148
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact70 : TopologyByExample.CountableHomeomorphismGroup (sp2) := by
  have h152 : (Countable (sp2)) → (TopologyByExample.UniquelyHomogeneousSpace (sp2)) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    let : TopologyByExample.UniquelyHomogeneousSpace (sp2) := h2
    exact («conditional_rule.countable-uniquely-homogeneous-implies-countable-homeo» (X := X) : TopologyByExample.CountableHomeomorphismGroup (sp2))
  have h145 : TopologyByExample.CountableHomeomorphismGroup (sp2) := propLogic21 (Countable (sp2)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.UniquelyHomogeneousSpace (sp2)) fact66 fact69 h152
  exact h145
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact71 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h156 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h155 : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic3 (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact58 h156
  exact h155
private theorem fact72 : T0Space TopologyByExample.Spaces.GapGrid.X := TopologyByExample.Spaces.GapGrid.t0Space
private theorem fact73 : ¬(T1Space TopologyByExample.Spaces.GapGrid.X) := TopologyByExample.Spaces.GapGrid.not_t1
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact74 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := by
  have h158 : (R0Space TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : R0Space TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.r0-t0-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h157 : ¬(R0Space TopologyByExample.Spaces.GapGrid.X) := propLogic11 (R0Space TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact72 fact73 h158
  exact h157
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact75 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := by
  have h159 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) → (R0Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.open-orbits-torsion-implies-r0» (X := X) : R0Space TopologyByExample.Spaces.GapGrid.X)
  have h154 : ¬(TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) := propLogic16 (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (R0Space TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact71 fact74 h159
  exact h154
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact76 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
  have h160 : (((TopologyByExample.TorsionHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-torsion-homeomorphism-group» (X := X) : ((TopologyByExample.TorsionHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X)))
  have h153 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) := propLogic89 (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup TopologyByExample.Spaces.GapGrid.X) fact75 h160
  exact h153
private theorem fact77 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) := TopologyByExample.Spaces.GapGrid.refined_not_cog
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact78 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := by
  have h162 : (TopologyByExample.BihomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.BihomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    exact («conditional_rule.bihomogeneous-abelian-homeo-implies-torsion-homeo» (X := X) : TopologyByExample.TorsionHomeomorphismGroup (sp2))
  have h161 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) := propLogic17 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact68 fact76 h162
  exact h161
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact79 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := by
  have h164 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) → (TopologyByExample.BihomogeneousSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp2) := h1
    exact («conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := X) : TopologyByExample.BihomogeneousSpace (sp2))
  have h163 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) := propLogic7 (TopologyByExample.BihomogeneousSpace (sp2)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) fact78 h164
  exact h163
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact80 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := by
  have h167 : (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.homogeneous-implies-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X)
  have h166 : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.HomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact58 h167
  exact h166
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact81 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := by
  have h168 : (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-finitely-many-orbits» (X := X) : TopologyByExample.FinitelyManyOrbitsSpace (sp2))
  have h165 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := propLogic5 (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact80 h168
  exact h165
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact82 : TopologyByExample.OpenOrbitsSpace (sp2) := by
  have h170 : (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace (sp2)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.cofinite-refinement-open-orbits» (X := X) : TopologyByExample.OpenOrbitsSpace (sp2))
  have h169 : TopologyByExample.OpenOrbitsSpace (sp2) := propLogic5 (TopologyByExample.OpenOrbitsSpace (sp2)) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) fact71 h170
  exact h169
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact83 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
  have h174 : (Subsingleton TopologyByExample.Spaces.GapGrid.X) → (Finite TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : Subsingleton TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.subsingleton-implies-finite» (X := X) : Finite TopologyByExample.Spaces.GapGrid.X)
  have h173 : ¬(Subsingleton TopologyByExample.Spaces.GapGrid.X) := propLogic7 (Finite TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact60 h174
  exact h173
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact84 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := by
  have h175 : (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) → (Subsingleton TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X := h2
    exact («conditional_rule.uniquely-homogeneous-hfpp-implies-subsingleton» (X := X) : Subsingleton TopologyByExample.Spaces.GapGrid.X)
  have h172 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) := propLogic15 (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) (Subsingleton TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.UniquelyHomogeneousSpace TopologyByExample.Spaces.GapGrid.X) fact57 fact83 h175
  exact h172
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact85 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := by
  have h176 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-homeomorphism-fixed-point-property» (X := X) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp2)) → (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X)))
  have h171 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) := propLogic89 (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) (TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.Spaces.GapGrid.X) fact84 h176
  exact h171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact86 : T1Space (sp2) := by
  have h180 : (((T1Space (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-t1» (X := X) : ((T1Space (sp2))))
  have h179 : T1Space (sp2) := propLogic102 (T1Space (sp2)) h180
  exact h179
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact87 : T0Space (sp2) := by
  have h181 : (T1Space (sp2)) → (T0Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : T1Space (sp2) := h1
    exact («conditional_rule.t1-implies-t0» (X := X) : T0Space (sp2))
  have h178 : T0Space (sp2) := propLogic5 (T0Space (sp2)) (T1Space (sp2)) fact86 h181
  exact h178
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact88 : ¬(DiscreteTopology (sp2)) := by
  have h183 : (DiscreteTopology (sp2)) → (TopologyByExample.CompactOpenHomeoGroup (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : DiscreteTopology (sp2) := h1
    exact («conditional_rule.discrete-implies-compact-open-homeo-group» (X := X) : TopologyByExample.CompactOpenHomeoGroup (sp2))
  have h182 : ¬(DiscreteTopology (sp2)) := propLogic7 (TopologyByExample.CompactOpenHomeoGroup (sp2)) (DiscreteTopology (sp2)) fact77 h183
  exact h182
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact89 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := by
  have h184 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (T0Space (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp2) := h2
    let : T0Space (sp2) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h177 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) := propLogic107 (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology (sp2)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) (T0Space (sp2)) fact68 fact87 fact88 h184
  exact h177
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact90 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := by
  have h186 : (Countable (sp2)) → (¬(DiscreteTopology (sp2))) → (¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2))) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    exact («conditional_rule.countable-not-discrete-not-cdh» (X := X) (h2 := h2) : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)))
  have h185 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) := propLogic77 (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp2)) (DiscreteTopology (sp2)) fact66 fact88 h186
  exact h185
private theorem fact91 : PreirreducibleSpace (sp2) := TopologyByExample.Spaces.GapGrid.refined_hyperconnected
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact92 : ¬(Subsingleton (sp2)) := by
  have h190 : ((Subsingleton (sp2)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-subsingleton» (X := X) : (Subsingleton (sp2)) ↔ (Subsingleton TopologyByExample.Spaces.GapGrid.X))
  have h189 : ¬(Subsingleton (sp2)) := propLogic108 (Subsingleton (sp2)) (Subsingleton TopologyByExample.Spaces.GapGrid.X) fact83 h190
  exact h189
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact93 : ¬(T2Space (sp2)) := by
  have h191 : (PreirreducibleSpace (sp2)) → (T2Space (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : PreirreducibleSpace (sp2) := h1
    let : T2Space (sp2) := h2
    exact («conditional_rule.hyperconnected-t2-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h188 : ¬(T2Space (sp2)) := propLogic16 (PreirreducibleSpace (sp2)) (Subsingleton (sp2)) (T2Space (sp2)) fact91 fact92 h191
  exact h188
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact94 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := by
  have h192 : (T0Space (sp2)) → (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : T0Space (sp2) := h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp2) := h2
    exact («conditional_rule.t0-admits-group-implies-t2» (X := X) : T2Space (sp2))
  have h187 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) := propLogic0 (TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) (T0Space (sp2)) (T2Space (sp2)) fact87 fact93 h192
  exact h187
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact95 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := by
  have h195 : (CompactSpace TopologyByExample.Spaces.GapGrid.X) → (T0Space TopologyByExample.Spaces.GapGrid.X) → (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) → (T1Space TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1 h2 h3
    let : CompactSpace TopologyByExample.Spaces.GapGrid.X := h1
    let : T0Space TopologyByExample.Spaces.GapGrid.X := h2
    let : TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X := h3
    exact («conditional_rule.compact-t0-open-orbits-implies-t1» (X := X) : T1Space TopologyByExample.Spaces.GapGrid.X)
  have h194 : ¬(CompactSpace TopologyByExample.Spaces.GapGrid.X) := propLogic14 (CompactSpace TopologyByExample.Spaces.GapGrid.X) (TopologyByExample.OpenOrbitsSpace TopologyByExample.Spaces.GapGrid.X) (T0Space TopologyByExample.Spaces.GapGrid.X) (T1Space TopologyByExample.Spaces.GapGrid.X) fact72 fact71 fact73 h195
  exact h194
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact96 : ¬(CompactSpace (sp2)) := by
  have h196 : ((CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-compact» (X := X) : (CompactSpace (sp2)) ↔ (CompactSpace TopologyByExample.Spaces.GapGrid.X))
  have h193 : ¬(CompactSpace (sp2)) := propLogic108 (CompactSpace (sp2)) (CompactSpace TopologyByExample.Spaces.GapGrid.X) fact95 h196
  exact h193
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact97 : TopologyByExample.StronglyConnectedSpace (sp2) := by
  have h199 : (PreirreducibleSpace (sp2)) → (TopologyByExample.StronglyConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : PreirreducibleSpace (sp2) := h1
    exact («conditional_rule.hyperconnected-implies-strongly-connected» (X := X) : TopologyByExample.StronglyConnectedSpace (sp2))
  have h198 : TopologyByExample.StronglyConnectedSpace (sp2) := propLogic3 (PreirreducibleSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact91 h199
  exact h198
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact98 : PreconnectedSpace (sp2) := by
  have h200 : (TopologyByExample.StronglyConnectedSpace (sp2)) → (PreconnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologyByExample.StronglyConnectedSpace (sp2) := h1
    exact («conditional_rule.strongly-connected-implies-connected» (X := X) : PreconnectedSpace (sp2))
  have h197 : PreconnectedSpace (sp2) := propLogic5 (PreconnectedSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) fact97 h200
  exact h197
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact99 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := by
  have h202 : (TopologicalSpace.MetrizableSpace (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TopologicalSpace.MetrizableSpace (sp2) := h1
    exact («conditional_rule.metrizable-implies-t2» (X := X) : T2Space (sp2))
  have h201 : ¬(TopologicalSpace.MetrizableSpace (sp2)) := propLogic10 (TopologicalSpace.MetrizableSpace (sp2)) (T2Space (sp2)) fact93 h202
  exact h201
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact100 : ¬(Finite (sp2)) := by
  have h204 : ((Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X)) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-finite» (X := X) : (Finite (sp2)) ↔ (Finite TopologyByExample.Spaces.GapGrid.X))
  have h203 : ¬(Finite (sp2)) := propLogic108 (Finite (sp2)) (Finite TopologyByExample.Spaces.GapGrid.X) fact60 h204
  exact h203
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact101 : ¬(TopologyByExample.RigidSpace (sp0)) := by
  have h206 : (((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp2))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace (sp2))) ∧ ((TopologyByExample.RigidSpace (sp0)) → (TopologyByExample.RigidSpace Bool)))
  have h205 : ¬(TopologyByExample.RigidSpace (sp0)) := propLogic64 (TopologyByExample.RigidSpace (sp0)) (TopologyByExample.RigidSpace Bool) (TopologyByExample.RigidSpace (sp2)) fact63 h206
  exact h205
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact102 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := by
  have h208 : (((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp0)) → (TopologyByExample.FiniteHomeomorphismGroup Bool)))
  have h207 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) := propLogic64 (TopologyByExample.FiniteHomeomorphismGroup (sp0)) (TopologyByExample.FiniteHomeomorphismGroup Bool) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) fact64 h208
  exact h207
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact103 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) := by
  have h211 : (TopologyByExample.HomogeneousSpace (sp2)) → (TopologyByExample.HasIsolatedPoint (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.HomogeneousSpace (sp2) := h1
    let : TopologyByExample.HasIsolatedPoint (sp2) := h2
    exact («conditional_rule.homogeneous-has-isolated-point-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h210 : ¬(TopologyByExample.HasIsolatedPoint (sp2)) := propLogic9 (DiscreteTopology (sp2)) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomogeneousSpace (sp2)) fact67 fact88 h211
  exact h210
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition104 : Nonempty (sp2) := by
  have h212 : Nonempty (sp2) := ⟨⟨⟨0, 0⟩⟩⟩
  exact h212
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition105 : Nonempty Bool := by
  have h215 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h215
  have h214 : Nonempty Bool := (by
    let X := Bool
    let h_nontrivial := h215
    exact (inferInstance))
  exact h214
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact106 : TopologyByExample.CountableHomeomorphismGroup (sp0) := by
  have h213 : Nonempty (sp2) := condition104
  have h216 : Nonempty Bool := condition105
  have h217 : (((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp0)))) := by
    clear * - h213 h216
    let X : Type _ := sp2
    let Y : Type _ := Bool
    let : Nonempty (sp2) := h213
    let : Nonempty Bool := h216
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) → (TopologyByExample.CountableHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp0))))
  have h209 : TopologyByExample.CountableHomeomorphismGroup (sp0) := propLogic84 (TopologyByExample.CountableHomeomorphismGroup (sp0)) (TopologyByExample.CountableHomeomorphismGroup Bool) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp2)) Shared03.fact1 fact70 Shared03.fact45 fact103 h217
  exact h209
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact107 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := by
  have h219 : Nonempty (sp2) := condition104
  have h220 : Nonempty Bool := condition105
  have h221 : (((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0)))) := by
    clear * - h219 h220
    let X : Type _ := sp2
    let Y : Type _ := Bool
    let : Nonempty (sp2) := h219
    let : Nonempty Bool := h220
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Bool) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup Bool) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp0))))
  have h218 : TopologyByExample.AbelianHomeomorphismGroup (sp0) := propLogic84 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (TopologyByExample.AbelianHomeomorphismGroup Bool) (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (DiscreteTopology Bool) (TopologyByExample.HasIsolatedPoint (sp2)) Shared03.fact1 fact68 Shared03.fact41 fact103 h221
  exact h218
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact108 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := by
  have h223 : (((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp0)) → (TopologyByExample.TorsionHomeomorphismGroup Bool)))
  have h222 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) := propLogic64 (TopologyByExample.TorsionHomeomorphismGroup (sp0)) (TopologyByExample.TorsionHomeomorphismGroup Bool) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) fact76 h223
  exact h222
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact109 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := by
  have h225 : (((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp2))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup (sp2))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp0)) → (TopologyByExample.CompactOpenHomeoGroup Bool)))
  have h224 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp0)) := propLogic64 (TopologyByExample.CompactOpenHomeoGroup (sp0)) (TopologyByExample.CompactOpenHomeoGroup Bool) (TopologyByExample.CompactOpenHomeoGroup (sp2)) fact77 h225
  exact h224
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact110 : LocallyConnectedSpace (sp2) := by
  have h229 : (PreirreducibleSpace (sp2)) → (LocallyConnectedSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : PreirreducibleSpace (sp2) := h1
    exact («conditional_rule.open-sets-meet-locally-connected» (X := X) : LocallyConnectedSpace (sp2))
  have h228 : LocallyConnectedSpace (sp2) := propLogic3 (PreirreducibleSpace (sp2)) (LocallyConnectedSpace (sp2)) fact91 h229
  exact h228
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact111 : ¬(TotallyDisconnectedSpace (sp2)) := by
  have h230 : (LocallyConnectedSpace (sp2)) → (TotallyDisconnectedSpace (sp2)) → (DiscreteTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : LocallyConnectedSpace (sp2) := h1
    let : TotallyDisconnectedSpace (sp2) := h2
    exact («conditional_rule.locally-connected-totally-disconnected-implies-discrete» (X := X) : DiscreteTopology (sp2))
  have h227 : ¬(TotallyDisconnectedSpace (sp2)) := propLogic13 (DiscreteTopology (sp2)) (LocallyConnectedSpace (sp2)) (TotallyDisconnectedSpace (sp2)) fact110 fact88 h230
  exact h227
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact112 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := by
  have h231 : Nonempty (sp2) := condition104
  have h232 : Nonempty Bool := condition105
  have h233 : (((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp2)))) := by
    clear * - h231 h232
    let X : Type _ := sp2
    let Y : Type _ := Bool
    let : Nonempty (sp2) := h231
    let : Nonempty Bool := h232
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace Bool)) ∧ ((LocallyCompactSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (LocallyCompactSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace Bool)) ∧ ((TotallyDisconnectedSpace Bool) → (TopologyByExample.HomogeneousSpace (sp0)) → (TotallyDisconnectedSpace (sp2))))
  have h226 : ¬(TopologyByExample.HomogeneousSpace (sp0)) := propLogic109 (TopologyByExample.HomogeneousSpace (sp0)) (LocallyCompactSpace Bool) (LocallyCompactSpace (sp2)) (TotallyDisconnectedSpace Bool) (TotallyDisconnectedSpace (sp2)) fact111 Shared03.fact39 h233
  exact h226
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact113 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := by
  have h235 : (TopologyByExample.BihomogeneousSpace (sp0)) → (TopologyByExample.HomogeneousSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp0) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp0))
  have h234 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) := propLogic10 (TopologyByExample.BihomogeneousSpace (sp0)) (TopologyByExample.HomogeneousSpace (sp0)) fact112 h235
  exact h234
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact114 : ¬(PreconnectedSpace (sp0)) := by
  have h238 : Nonempty (sp2) := condition104
  have h239 : Nonempty Bool := condition105
  have h240 : (((PreconnectedSpace (sp0)) → False)) := by
    clear * - h238 h239
    let X : Type _ := sp2
    let Y : Type _ := Bool
    let : Nonempty (sp2) := h238
    let : Nonempty Bool := h239
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp0)) → False))
  have h237 : ¬(PreconnectedSpace (sp0)) := propLogic56 (PreconnectedSpace (sp0)) h240
  exact h237
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact115 : ¬(TotallySeparatedSpace (sp2)) := by
  have h243 : (TotallySeparatedSpace (sp2)) → (T2Space (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1
    let : TotallySeparatedSpace (sp2) := h1
    exact («conditional_rule.totally-separated-implies-t2» (X := X) : T2Space (sp2))
  have h242 : ¬(TotallySeparatedSpace (sp2)) := propLogic7 (T2Space (sp2)) (TotallySeparatedSpace (sp2)) fact93 h243
  exact h242
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact116 : ¬(TotallySeparatedSpace (sp0)) := by
  have h244 : ((TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp2)) ∧ (TotallySeparatedSpace Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp0)) ↔ (TotallySeparatedSpace (sp2)) ∧ (TotallySeparatedSpace Bool))
  have h241 : ¬(TotallySeparatedSpace (sp0)) := propLogic69 (TotallySeparatedSpace (sp0)) (TotallySeparatedSpace Bool) (TotallySeparatedSpace (sp2)) fact115 h244
  exact h241
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact117 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := by
  have h245 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (TotallySeparatedSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp0) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp0))
  have h236 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) := propLogic58 (PreconnectedSpace (sp0)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) (TotallySeparatedSpace (sp0)) fact114 fact116 h245
  exact h236
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact118 : ¬(DiscreteTopology (sp0)) := by
  have h248 : ((DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp2)) ∧ (DiscreteTopology Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp0)) ↔ (DiscreteTopology (sp2)) ∧ (DiscreteTopology Bool))
  have h247 : ¬(DiscreteTopology (sp0)) := propLogic69 (DiscreteTopology (sp0)) (DiscreteTopology Bool) (DiscreteTopology (sp2)) fact88 h248
  exact h247
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact119 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := by
  have h249 : (TopologyByExample.UniquelyHomogeneousSpace (sp0)) → (¬(PreconnectedSpace (sp0))) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp0) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp0))
  have h246 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) := propLogic49 (PreconnectedSpace (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.UniquelyHomogeneousSpace (sp0)) fact114 fact118 h249
  exact h246
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact120 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := by
  have h251 : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) → (TopologyByExample.FinitelyManyOrbitsSpace Bool) → (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Bool := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp0))
  have h250 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) := propLogic45 (TopologyByExample.FinitelyManyOrbitsSpace (sp0)) (TopologyByExample.FinitelyManyOrbitsSpace Bool) (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) fact81 Shared03.fact46 h251
  exact h250
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact121 : TopologyByExample.OpenOrbitsSpace (sp0) := by
  have h253 : ((TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp2)) ∧ (TopologyByExample.OpenOrbitsSpace Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp0)) ↔ (TopologyByExample.OpenOrbitsSpace (sp2)) ∧ (TopologyByExample.OpenOrbitsSpace Bool))
  have h252 : TopologyByExample.OpenOrbitsSpace (sp0) := propLogic66 (TopologyByExample.OpenOrbitsSpace (sp0)) (TopologyByExample.OpenOrbitsSpace Bool) (TopologyByExample.OpenOrbitsSpace (sp2)) fact82 Shared03.fact48 h253
  exact h252
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact122 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := by
  have h255 : (((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-hfpp-reflects» (X := X) (Y := Y) : ((TopologyByExample.HomeomorphismFixedPointProperty (sp0)) → (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty Bool)))
  have h254 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) := propLogic70 (TopologyByExample.HomeomorphismFixedPointProperty (sp0)) (TopologyByExample.HomeomorphismFixedPointProperty Bool) (TopologyByExample.HomeomorphismFixedPointProperty (sp2)) fact85 Shared03.fact27 h255
  exact h254
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact123 : T0Space (sp0) := by
  have h258 : ((T0Space (sp0)) ↔ (T0Space (sp2)) ∧ (T0Space Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp0)) ↔ (T0Space (sp2)) ∧ (T0Space Bool))
  have h257 : T0Space (sp0) := propLogic66 (T0Space (sp0)) (T0Space Bool) (T0Space (sp2)) fact87 Shared03.fact3 h258
  exact h257
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact124 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := by
  have h259 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) → (TopologyByExample.AbelianHomeomorphismGroup (sp0)) → (T0Space (sp0)) → (DiscreteTopology (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp0) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp0) := h2
    let : T0Space (sp0) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp0))
  have h256 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) := propLogic107 (TopologyByExample.AbelianHomeomorphismGroup (sp0)) (DiscreteTopology (sp0)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) (T0Space (sp0)) fact107 fact123 fact118 h259
  exact h256
private theorem fact125 : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := inferInstance
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact126 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := by
  have h264 : (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    intro h1
    let : AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X := h1
    exact («conditional_rule.alexandrov-implies-first-countable» (X := X) : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)
  have h263 : FirstCountableTopology TopologyByExample.Spaces.GapGrid.X := propLogic3 (AlexandrovDiscrete TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact125 h264
  exact h263
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact127 : FirstCountableTopology (sp2) := by
  have h265 : (((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp2)))) := by
    clear * -
    let X : Type _ := TopologyByExample.Spaces.GapGrid.X
    exact («conditional_rule.cofinite-refinement-first-countable» (X := X) : ((FirstCountableTopology (sp2)) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X)) ∧ ((Countable TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) → (FirstCountableTopology (sp2))))
  have h262 : FirstCountableTopology (sp2) := propLogic110 (Countable TopologyByExample.Spaces.GapGrid.X) (FirstCountableTopology (sp2)) (FirstCountableTopology TopologyByExample.Spaces.GapGrid.X) fact65 fact126 h265
  exact h262
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact128 : SecondCountableTopology (sp2) := by
  have h266 : (Countable (sp2)) → (FirstCountableTopology (sp2)) → (SecondCountableTopology (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : Countable (sp2) := h1
    let : FirstCountableTopology (sp2) := h2
    exact («conditional_rule.countable-first-countable-implies-second-countable» (X := X) : SecondCountableTopology (sp2))
  have h261 : SecondCountableTopology (sp2) := propLogic19 (Countable (sp2)) (FirstCountableTopology (sp2)) (SecondCountableTopology (sp2)) fact66 fact127 h266
  exact h261
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact129 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := by
  have h267 : (((SecondCountableTopology (sp2)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp2)) → (DiscreteTopology (sp2))) ∧ ((SecondCountableTopology (sp2)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Bool) → (DiscreteTopology Bool))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable (sp2)) → (DiscreteTopology (sp2))) ∧ ((SecondCountableTopology (sp2)) → (SecondCountableTopology Bool) → (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) → (Countable Bool) → (DiscreteTopology Bool)))
  have h260 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp0)) := propLogic111 (Countable Bool) (Countable (sp2)) (TopologyByExample.CountableDenseHomogeneousSpace (sp0)) (DiscreteTopology Bool) (DiscreteTopology (sp2)) (SecondCountableTopology Bool) (SecondCountableTopology (sp2)) fact128 Shared03.fact33 fact66 fact88 h267
  exact h260
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact130 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp2)) := by
  have h272 : (TopologyByExample.StronglyConnectedSpace (sp2)) → (TopologyByExample.FunctionallyHausdorffSpace (sp2)) → (Subsingleton (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : TopologyByExample.StronglyConnectedSpace (sp2) := h1
    let : TopologyByExample.FunctionallyHausdorffSpace (sp2) := h2
    exact («conditional_rule.strongly-connected-functionally-hausdorff-implies-subsingleton» (X := X) : Subsingleton (sp2))
  have h271 : ¬(TopologyByExample.FunctionallyHausdorffSpace (sp2)) := propLogic0 (TopologyByExample.FunctionallyHausdorffSpace (sp2)) (TopologyByExample.StronglyConnectedSpace (sp2)) (Subsingleton (sp2)) fact97 fact92 h272
  exact h271
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact131 : ¬(CompletelyRegularSpace (sp2)) := by
  have h273 : (CompletelyRegularSpace (sp2)) → (T0Space (sp2)) → (TopologyByExample.FunctionallyHausdorffSpace (sp2)) := by
    clear * -
    let X : Type _ := sp2
    intro h1 h2
    let : CompletelyRegularSpace (sp2) := h1
    let : T0Space (sp2) := h2
    exact («conditional_rule.completely-regular-t0-implies-functionally-hausdorff» (X := X) : TopologyByExample.FunctionallyHausdorffSpace (sp2))
  have h270 : ¬(CompletelyRegularSpace (sp2)) := propLogic24 (CompletelyRegularSpace (sp2)) (TopologyByExample.FunctionallyHausdorffSpace (sp2)) (T0Space (sp2)) fact87 fact130 h273
  exact h270
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact132 : ¬(CompletelyRegularSpace (sp0)) := by
  have h274 : ((CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp2)) ∧ (CompletelyRegularSpace Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp0)) ↔ (CompletelyRegularSpace (sp2)) ∧ (CompletelyRegularSpace Bool))
  have h269 : ¬(CompletelyRegularSpace (sp0)) := propLogic69 (CompletelyRegularSpace (sp0)) (CompletelyRegularSpace Bool) (CompletelyRegularSpace (sp2)) fact131 h274
  exact h269
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact133 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := by
  have h275 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) → (CompletelyRegularSpace (sp0)) := by
    clear * -
    let X : Type _ := sp0
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp0) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp0))
  have h268 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) := propLogic10 (TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) (CompletelyRegularSpace (sp0)) fact132 h275
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact134 : T1Space (sp0) := by
  have h277 : ((T1Space (sp0)) ↔ (T1Space (sp2)) ∧ (T1Space Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp0)) ↔ (T1Space (sp2)) ∧ (T1Space Bool))
  have h276 : T1Space (sp0) := propLogic66 (T1Space (sp0)) (T1Space Bool) (T1Space (sp2)) fact86 Shared03.fact36 h277
  exact h276
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact135 : ¬(T2Space (sp0)) := by
  have h279 : ((T2Space (sp0)) ↔ (T2Space (sp2)) ∧ (T2Space Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp0)) ↔ (T2Space (sp2)) ∧ (T2Space Bool))
  have h278 : ¬(T2Space (sp0)) := propLogic69 (T2Space (sp0)) (T2Space Bool) (T2Space (sp2)) fact93 h279
  exact h278
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact136 : ¬(CompactSpace (sp0)) := by
  have h281 : ((CompactSpace (sp0)) ↔ (CompactSpace (sp2)) ∧ (CompactSpace Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp0)) ↔ (CompactSpace (sp2)) ∧ (CompactSpace Bool))
  have h280 : ¬(CompactSpace (sp0)) := propLogic69 (CompactSpace (sp0)) (CompactSpace Bool) (CompactSpace (sp2)) fact96 h281
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact137 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := by
  have h283 : ((TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp2)) ∧ (TopologicalSpace.MetrizableSpace Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp0)) ↔ (TopologicalSpace.MetrizableSpace (sp2)) ∧ (TopologicalSpace.MetrizableSpace Bool))
  have h282 : ¬(TopologicalSpace.MetrizableSpace (sp0)) := propLogic69 (TopologicalSpace.MetrizableSpace (sp0)) (TopologicalSpace.MetrizableSpace Bool) (TopologicalSpace.MetrizableSpace (sp2)) fact99 h283
  exact h282
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact138 : ¬(Finite (sp0)) := by
  have h285 : ((Finite (sp0)) ↔ (Finite (sp2)) ∧ (Finite Bool)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Bool
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp0)) ↔ (Finite (sp2)) ∧ (Finite Bool))
  have h284 : ¬(Finite (sp0)) := propLogic69 (Finite (sp0)) (Finite Bool) (Finite (sp2)) fact100 h285
  exact h284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact139 : ¬(TopologyByExample.RigidSpace (sp1)) := by
  have h287 : (((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp2))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-not-rigid-clauses» (X := X) (Y := Y) : ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace (sp2))) ∧ ((TopologyByExample.RigidSpace (sp1)) → (TopologyByExample.RigidSpace Unit)))
  have h286 : ¬(TopologyByExample.RigidSpace (sp1)) := propLogic50 (TopologyByExample.RigidSpace (sp1)) (TopologyByExample.RigidSpace (sp2)) (TopologyByExample.RigidSpace Unit) fact63 h287
  exact h286
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact140 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := by
  have h289 : (((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.FiniteHomeomorphismGroup (sp1)) → (TopologyByExample.FiniteHomeomorphismGroup Unit)))
  have h288 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) := propLogic50 (TopologyByExample.FiniteHomeomorphismGroup (sp1)) (TopologyByExample.FiniteHomeomorphismGroup (sp2)) (TopologyByExample.FiniteHomeomorphismGroup Unit) fact64 h289
  exact h288
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition141 : Nonempty Unit := by
  have h292 : Nonempty Unit := inferInstance
  exact h292
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact142 : TopologyByExample.CountableHomeomorphismGroup (sp1) := by
  have h291 : Nonempty (sp2) := condition104
  have h293 : Nonempty Unit := condition141
  have h294 : (((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp1)))) := by
    clear * - h291 h293
    let X : Type _ := sp2
    let Y : Type _ := Unit
    let : Nonempty (sp2) := h291
    let : Nonempty Unit := h293
    exact («conditional_rule.sum-nd-countable-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.CountableHomeomorphismGroup (sp2)) → (TopologyByExample.CountableHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.CountableHomeomorphismGroup (sp1))))
  have h290 : TopologyByExample.CountableHomeomorphismGroup (sp1) := propLogic80 (TopologyByExample.CountableHomeomorphismGroup (sp1)) (TopologyByExample.CountableHomeomorphismGroup (sp2)) (TopologyByExample.CountableHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp2)) Shared03.fact79 fact70 Shared03.fact81 fact103 h294
  exact h290
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact143 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := by
  have h296 : Nonempty (sp2) := condition104
  have h297 : Nonempty Unit := condition141
  have h298 : (((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1)))) := by
    clear * - h296 h297
    let X : Type _ := sp2
    let Y : Type _ := Unit
    let : Nonempty (sp2) := h296
    let : Nonempty Unit := h297
    exact («conditional_rule.sum-nd-abelian-homeo» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.AbelianHomeomorphismGroup (sp2)) → (TopologyByExample.AbelianHomeomorphismGroup Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.AbelianHomeomorphismGroup (sp1))))
  have h295 : TopologyByExample.AbelianHomeomorphismGroup (sp1) := propLogic80 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (TopologyByExample.AbelianHomeomorphismGroup (sp2)) (TopologyByExample.AbelianHomeomorphismGroup Unit) (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp2)) Shared03.fact79 fact68 Shared03.fact73 fact103 h298
  exact h295
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact144 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := by
  have h300 : (((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-torsion-homeo-reflects» (X := X) (Y := Y) : ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup (sp2))) ∧ ((TopologyByExample.TorsionHomeomorphismGroup (sp1)) → (TopologyByExample.TorsionHomeomorphismGroup Unit)))
  have h299 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) := propLogic50 (TopologyByExample.TorsionHomeomorphismGroup (sp1)) (TopologyByExample.TorsionHomeomorphismGroup (sp2)) (TopologyByExample.TorsionHomeomorphismGroup Unit) fact76 h300
  exact h299
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact145 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := by
  have h302 : (((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp2))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact-open-homeo-group-reflects» (X := X) (Y := Y) : ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup (sp2))) ∧ ((TopologyByExample.CompactOpenHomeoGroup (sp1)) → (TopologyByExample.CompactOpenHomeoGroup Unit)))
  have h301 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp1)) := propLogic50 (TopologyByExample.CompactOpenHomeoGroup (sp1)) (TopologyByExample.CompactOpenHomeoGroup (sp2)) (TopologyByExample.CompactOpenHomeoGroup Unit) fact77 h302
  exact h301
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact146 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := by
  have h304 : Nonempty (sp2) := condition104
  have h305 : Nonempty Unit := condition141
  have h306 : (((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp2)))) := by
    clear * - h304 h305
    let X : Type _ := sp2
    let Y : Type _ := Unit
    let : Nonempty (sp2) := h304
    let : Nonempty Unit := h305
    exact («conditional_rule.sum-mismatch-not-homogeneous» (X := X) (Y := Y) : ((LocallyCompactSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace Unit)) ∧ ((LocallyCompactSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (LocallyCompactSpace (sp2))) ∧ ((TotallyDisconnectedSpace (sp2)) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace Unit)) ∧ ((TotallyDisconnectedSpace Unit) → (TopologyByExample.HomogeneousSpace (sp1)) → (TotallyDisconnectedSpace (sp2))))
  have h303 : ¬(TopologyByExample.HomogeneousSpace (sp1)) := propLogic112 (TopologyByExample.HomogeneousSpace (sp1)) (LocallyCompactSpace (sp2)) (LocallyCompactSpace Unit) (TotallyDisconnectedSpace (sp2)) (TotallyDisconnectedSpace Unit) fact111 Shared03.fact97 h306
  exact h303
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact147 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := by
  have h308 : (TopologyByExample.BihomogeneousSpace (sp1)) → (TopologyByExample.HomogeneousSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.BihomogeneousSpace (sp1) := h1
    exact («conditional_rule.bihomogeneous-implies-homogeneous» (X := X) : TopologyByExample.HomogeneousSpace (sp1))
  have h307 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) := propLogic10 (TopologyByExample.BihomogeneousSpace (sp1)) (TopologyByExample.HomogeneousSpace (sp1)) fact146 h308
  exact h307
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact148 : ¬(PreconnectedSpace (sp1)) := by
  have h311 : Nonempty (sp2) := condition104
  have h312 : Nonempty Unit := condition141
  have h313 : (((PreconnectedSpace (sp1)) → False)) := by
    clear * - h311 h312
    let X : Type _ := sp2
    let Y : Type _ := Unit
    let : Nonempty (sp2) := h311
    let : Nonempty Unit := h312
    exact («conditional_rule.sum-not-connected» (X := X) (Y := Y) : ((PreconnectedSpace (sp1)) → False))
  have h310 : ¬(PreconnectedSpace (sp1)) := propLogic56 (PreconnectedSpace (sp1)) h313
  exact h310
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact149 : ¬(TotallySeparatedSpace (sp1)) := by
  have h315 : ((TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (sp2)) ∧ (TotallySeparatedSpace Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-totally-separated» (X := X) (Y := Y) : (TotallySeparatedSpace (sp1)) ↔ (TotallySeparatedSpace (sp2)) ∧ (TotallySeparatedSpace Unit))
  have h314 : ¬(TotallySeparatedSpace (sp1)) := propLogic61 (TotallySeparatedSpace (sp1)) (TotallySeparatedSpace (sp2)) (TotallySeparatedSpace Unit) fact115 h315
  exact h314
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact150 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := by
  have h316 : (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (TotallySeparatedSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.StronglyTwoHomogeneousSpace (sp1) := h1
    exact («conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := X) (h2 := h2) : TotallySeparatedSpace (sp1))
  have h309 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) := propLogic58 (PreconnectedSpace (sp1)) (TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) (TotallySeparatedSpace (sp1)) fact148 fact149 h316
  exact h309
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact151 : ¬(DiscreteTopology (sp1)) := by
  have h319 : ((DiscreteTopology (sp1)) ↔ (DiscreteTopology (sp2)) ∧ (DiscreteTopology Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-discrete» (X := X) (Y := Y) : (DiscreteTopology (sp1)) ↔ (DiscreteTopology (sp2)) ∧ (DiscreteTopology Unit))
  have h318 : ¬(DiscreteTopology (sp1)) := propLogic61 (DiscreteTopology (sp1)) (DiscreteTopology (sp2)) (DiscreteTopology Unit) fact88 h319
  exact h318
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact152 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := by
  have h320 : (TopologyByExample.UniquelyHomogeneousSpace (sp1)) → (¬(PreconnectedSpace (sp1))) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2
    let : TopologyByExample.UniquelyHomogeneousSpace (sp1) := h1
    exact («conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := X) (h2 := h2) : DiscreteTopology (sp1))
  have h317 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) := propLogic49 (PreconnectedSpace (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.UniquelyHomogeneousSpace (sp1)) fact148 fact151 h320
  exact h317
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact153 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := by
  have h322 : (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) → (TopologyByExample.FinitelyManyOrbitsSpace Unit) → (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    intro h1 h2
    let : TopologyByExample.FinitelyManyOrbitsSpace (sp2) := h1
    let : TopologyByExample.FinitelyManyOrbitsSpace Unit := h2
    exact («conditional_rule.sum-finitely-many-orbits» (X := X) (Y := Y) : TopologyByExample.FinitelyManyOrbitsSpace (sp1))
  have h321 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) := propLogic44 (TopologyByExample.FinitelyManyOrbitsSpace (sp1)) (TopologyByExample.FinitelyManyOrbitsSpace (sp2)) (TopologyByExample.FinitelyManyOrbitsSpace Unit) fact81 Shared03.fact85 h322
  exact h321
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact154 : TopologyByExample.OpenOrbitsSpace (sp1) := by
  have h324 : ((TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (sp2)) ∧ (TopologyByExample.OpenOrbitsSpace Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-open-orbits» (X := X) (Y := Y) : (TopologyByExample.OpenOrbitsSpace (sp1)) ↔ (TopologyByExample.OpenOrbitsSpace (sp2)) ∧ (TopologyByExample.OpenOrbitsSpace Unit))
  have h323 : TopologyByExample.OpenOrbitsSpace (sp1) := propLogic53 (TopologyByExample.OpenOrbitsSpace (sp1)) (TopologyByExample.OpenOrbitsSpace (sp2)) (TopologyByExample.OpenOrbitsSpace Unit) fact82 Shared03.fact88 h324
  exact h323
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact155 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := by
  have h326 : Nonempty (sp2) := condition104
  have h327 : Nonempty Unit := condition141
  have h328 : (((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1)))) := by
    clear * - h326 h327
    let X : Type _ := sp2
    let Y : Type _ := Unit
    let : Nonempty (sp2) := h326
    let : Nonempty Unit := h327
    exact («conditional_rule.sum-nd-hfpp-right» (X := X) (Y := Y) : ((DiscreteTopology Unit) → (TopologyByExample.HomeomorphismFixedPointProperty Unit) → (TopologyByExample.HasIsolatedPoint (sp2)) ∨ (TopologyByExample.HomeomorphismFixedPointProperty (sp1))))
  have h325 : TopologyByExample.HomeomorphismFixedPointProperty (sp1) := propLogic85 (DiscreteTopology Unit) (TopologyByExample.HasIsolatedPoint (sp2)) (TopologyByExample.HomeomorphismFixedPointProperty (sp1)) (TopologyByExample.HomeomorphismFixedPointProperty Unit) Shared03.fact79 Shared03.fact86 fact103 h328
  exact h325
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact156 : T0Space (sp1) := by
  have h331 : ((T0Space (sp1)) ↔ (T0Space (sp2)) ∧ (T0Space Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t0» (X := X) (Y := Y) : (T0Space (sp1)) ↔ (T0Space (sp2)) ∧ (T0Space Unit))
  have h330 : T0Space (sp1) := propLogic53 (T0Space (sp1)) (T0Space (sp2)) (T0Space Unit) fact87 Shared03.fact93 h331
  exact h330
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact157 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := by
  have h332 : (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) → (TopologyByExample.AbelianHomeomorphismGroup (sp1)) → (T0Space (sp1)) → (DiscreteTopology (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1 h2 h3
    let : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) := h1
    let : TopologyByExample.AbelianHomeomorphismGroup (sp1) := h2
    let : T0Space (sp1) := h3
    exact («conditional_rule.slh-abelian-t0-implies-discrete» (X := X) : DiscreteTopology (sp1))
  have h329 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) := propLogic107 (TopologyByExample.AbelianHomeomorphismGroup (sp1)) (DiscreteTopology (sp1)) (TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) (T0Space (sp1)) fact143 fact156 fact151 h332
  exact h329
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact158 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := by
  have h334 : (((SecondCountableTopology (sp2)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp2)) → (DiscreteTopology (sp2))) ∧ ((SecondCountableTopology (sp2)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable Unit) → (DiscreteTopology Unit))) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-countable-cdh-discrete» (X := X) (Y := Y) : ((SecondCountableTopology (sp2)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable (sp2)) → (DiscreteTopology (sp2))) ∧ ((SecondCountableTopology (sp2)) → (SecondCountableTopology Unit) → (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) → (Countable Unit) → (DiscreteTopology Unit)))
  have h333 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp1)) := propLogic113 (Countable (sp2)) (Countable Unit) (TopologyByExample.CountableDenseHomogeneousSpace (sp1)) (DiscreteTopology (sp2)) (DiscreteTopology Unit) (SecondCountableTopology (sp2)) (SecondCountableTopology Unit) fact128 Shared03.fact90 fact66 fact88 h334
  exact h333
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact159 : ¬(CompletelyRegularSpace (sp1)) := by
  have h337 : ((CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (sp2)) ∧ (CompletelyRegularSpace Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-completely-regular» (X := X) (Y := Y) : (CompletelyRegularSpace (sp1)) ↔ (CompletelyRegularSpace (sp2)) ∧ (CompletelyRegularSpace Unit))
  have h336 : ¬(CompletelyRegularSpace (sp1)) := propLogic61 (CompletelyRegularSpace (sp1)) (CompletelyRegularSpace (sp2)) (CompletelyRegularSpace Unit) fact131 h337
  exact h336
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact160 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := by
  have h338 : (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) → (CompletelyRegularSpace (sp1)) := by
    clear * -
    let X : Type _ := sp1
    intro h1
    let : TopologyByExample.AdmitsTopologicalGroupStructure (sp1) := h1
    exact («conditional_rule.admits-group-implies-completely-regular» (X := X) : CompletelyRegularSpace (sp1))
  have h335 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) := propLogic10 (TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) (CompletelyRegularSpace (sp1)) fact159 h338
  exact h335
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact161 : T1Space (sp1) := by
  have h340 : ((T1Space (sp1)) ↔ (T1Space (sp2)) ∧ (T1Space Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t1» (X := X) (Y := Y) : (T1Space (sp1)) ↔ (T1Space (sp2)) ∧ (T1Space Unit))
  have h339 : T1Space (sp1) := propLogic53 (T1Space (sp1)) (T1Space (sp2)) (T1Space Unit) fact86 Shared03.fact95 h340
  exact h339
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact162 : ¬(T2Space (sp1)) := by
  have h342 : ((T2Space (sp1)) ↔ (T2Space (sp2)) ∧ (T2Space Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-t2» (X := X) (Y := Y) : (T2Space (sp1)) ↔ (T2Space (sp2)) ∧ (T2Space Unit))
  have h341 : ¬(T2Space (sp1)) := propLogic61 (T2Space (sp1)) (T2Space (sp2)) (T2Space Unit) fact93 h342
  exact h341
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact163 : ¬(CompactSpace (sp1)) := by
  have h344 : ((CompactSpace (sp1)) ↔ (CompactSpace (sp2)) ∧ (CompactSpace Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-compact» (X := X) (Y := Y) : (CompactSpace (sp1)) ↔ (CompactSpace (sp2)) ∧ (CompactSpace Unit))
  have h343 : ¬(CompactSpace (sp1)) := propLogic61 (CompactSpace (sp1)) (CompactSpace (sp2)) (CompactSpace Unit) fact96 h344
  exact h343
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact164 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := by
  have h346 : ((TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (sp2)) ∧ (TopologicalSpace.MetrizableSpace Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-metrizable» (X := X) (Y := Y) : (TopologicalSpace.MetrizableSpace (sp1)) ↔ (TopologicalSpace.MetrizableSpace (sp2)) ∧ (TopologicalSpace.MetrizableSpace Unit))
  have h345 : ¬(TopologicalSpace.MetrizableSpace (sp1)) := propLogic61 (TopologicalSpace.MetrizableSpace (sp1)) (TopologicalSpace.MetrizableSpace (sp2)) (TopologicalSpace.MetrizableSpace Unit) fact99 h346
  exact h345
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact165 : ¬(Finite (sp1)) := by
  have h348 : ((Finite (sp1)) ↔ (Finite (sp2)) ∧ (Finite Unit)) := by
    clear * -
    let X : Type _ := sp2
    let Y : Type _ := Unit
    exact («conditional_rule.sum-finite» (X := X) (Y := Y) : (Finite (sp1)) ↔ (Finite (sp2)) ∧ (Finite Unit))
  have h347 : ¬(Finite (sp1)) := propLogic61 (Finite (sp1)) (Finite (sp2)) (Finite Unit) fact100 h348
  exact h347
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
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared02.fact55, Shared02.fact48, Shared02.fact47, Shared02.fact38, Shared02.fact61, Shared02.fact42, Shared02.fact49, Shared02.fact40, fact28, fact29, Shared02.fact50, Shared02.fact54, Shared02.fact51, Shared02.fact53, Shared02.fact46, Shared02.fact39, Shared02.fact60, Shared02.fact59, Shared02.fact41, Shared02.fact44, Shared02.fact52, Shared02.fact36, Shared02.fact37⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared02.fact55) (dec_false Shared02.fact48) (dec_false Shared02.fact47) (dec_false Shared02.fact38) (dec_false Shared02.fact61) (dec_true Shared02.fact42) (dec_true Shared02.fact49) (dec_true Shared02.fact40) (dec_true fact28) (dec_false fact29) (dec_true Shared02.fact50) (dec_true Shared02.fact54) (dec_false Shared02.fact51) (dec_true Shared02.fact53) (dec_true Shared02.fact46) (dec_true Shared02.fact39) (dec_true Shared02.fact60) (dec_true Shared02.fact59) (dec_false Shared02.fact41) (dec_false Shared02.fact44) (dec_true Shared02.fact52) (dec_true Shared02.fact36) (dec_false Shared02.fact37)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared02.fact58, realises26⟩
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
-- 00110010011100001001000: cofinite-refinement-gap-grid
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness75 : (¬(TopologyByExample.RigidSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.HomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (TopologyByExample.OpenOrbitsSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (T1Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(T2Space (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(CompactSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (PreconnectedSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X)) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(DiscreteTopology (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) ∧ (¬(Finite (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X))) := ⟨fact63, fact64, fact70, fact68, fact76, fact77, fact67, fact78, fact79, fact69, fact81, fact82, fact85, fact89, fact90, fact94, fact86, fact93, fact96, fact98, fact99, fact88, fact100⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises75 : Core.studyRow (TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) = (fun i ↦ (593484 : Nat).testBit i.val) :=
  Core.mk_realises 593484 (dec_false fact63) (dec_false fact64) (dec_true fact70) (dec_true fact68) (dec_false fact76) (dec_false fact77) (dec_true fact67) (dec_false fact78) (dec_false fact79) (dec_true fact69) (dec_true fact81) (dec_true fact82) (dec_false fact85) (dec_false fact89) (dec_false fact90) (dec_false fact94) (dec_true fact86) (dec_false fact93) (dec_false fact96) (dec_true fact98) (dec_false fact99) (dec_false fact88) (dec_false fact100)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow75 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (593484 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X), inferInstance, fact87, realises75⟩
-- 00110000001100001000000: sum(cofinite-refinement-gap-grid, finite-discrete)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness90 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)))) := ⟨fact101, fact102, fact106, fact107, fact108, fact109, fact112, fact113, fact117, fact119, fact120, fact121, fact122, fact124, fact129, fact133, fact134, fact135, fact136, fact114, fact137, fact118, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises90 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)) = (fun i ↦ (68620 : Nat).testBit i.val) :=
  Core.mk_realises 68620 (dec_false fact101) (dec_false fact102) (dec_true fact106) (dec_true fact107) (dec_false fact108) (dec_false fact109) (dec_false fact112) (dec_false fact113) (dec_false fact117) (dec_false fact119) (dec_true fact120) (dec_true fact121) (dec_false fact122) (dec_false fact124) (dec_false fact129) (dec_false fact133) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact114) (dec_false fact137) (dec_false fact118) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow90 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (68620 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Bool)), inferInstance, fact123, realises90⟩
-- 00110000001110001000000: sum(cofinite-refinement-gap-grid, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness91 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (T1Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit))) ∧ (¬(T2Space ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(CompactSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(DiscreteTopology ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) ∧ (¬(Finite ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)))) := ⟨fact139, fact140, fact142, fact143, fact144, fact145, fact146, fact147, fact150, fact152, fact153, fact154, fact155, fact157, fact158, fact160, fact161, fact162, fact163, fact148, fact164, fact151, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises91 : Core.studyRow ((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)) = (fun i ↦ (72716 : Nat).testBit i.val) :=
  Core.mk_realises 72716 (dec_false fact139) (dec_false fact140) (dec_true fact142) (dec_true fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact150) (dec_false fact152) (dec_true fact153) (dec_true fact154) (dec_true fact155) (dec_false fact157) (dec_false fact158) (dec_false fact160) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact148) (dec_false fact164) (dec_false fact151) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow91 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (72716 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.CofiniteRefinement TopologyByExample.Spaces.GapGrid.X) ⊕ (Unit)), inferInstance, fact156, realises91⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
