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
public import TopologyByExample.Spaces.BaireSpace
public import TopologyByExample.Spaces.CofiniteNat
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
public import TopologyByExample.Spaces.DiscreteNat
public import TopologyByExample.Spaces.DiscreteSourceCardinalities
public import TopologyByExample.Spaces.DuncanSpace
public import TopologyByExample.Spaces.FranklinRajagopalanPowerNormal
public import TopologyByExample.Spaces.FranklinRajagopalanSums
public import TopologyByExample.Spaces.HomeomorphismGroupSpaces
public import TopologyByExample.Spaces.NovakCompleteNormal
public import TopologyByExample.Spaces.NovakPair
public import TopologyByExample.Spaces.NovakProperties
public import TopologyByExample.Spaces.OpenNatIndiscreteLoopCube
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Theorems.AlexandrovSpaces
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ArcTransfers
import TopologyByExample.Theorems.BoundedClosedHausdorff
import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CantorBendixsonRank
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
import TopologyByExample.Theorems.PowerGroups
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
import TopologyByExample.Theorems.TriageBatch7Theorems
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
private noncomputable abbrev sp0 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp1 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp2 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev sp3 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)
private noncomputable abbrev sp4 := (ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp5 := (TopologyByExample.Appert) × (ℕ × OnePoint ℕ)
private noncomputable abbrev sp6 := (TopologyByExample.FourPointCrown) ⊕ (ℕ)
private noncomputable abbrev sp7 := (CofiniteTopology ℕ) ⊕ (ℕ)
private theorem fact0 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic0 _ _ Shared03.fact133 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1 : Nonempty ℕ := by
  have h5 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h5
  have h4 : Nonempty ℕ := (by
    let X := ℕ
    let h_infinite := h5
    exact (inferInstance))
  exact h4
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition2 : Nonempty (OnePoint ℕ) := by
  have h7 : Nonempty (OnePoint ℕ) := inferInstance
  exact h7
private theorem fact3 : ¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ)) :=
  have _h6 : Nonempty ℕ := condition1
  have _h8 : Nonempty (OnePoint ℕ) := condition2
  propLogic134 _ _ _ Shared03.fact155 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h13 : Nonempty ℕ := condition1
  have _h14 : Nonempty (OnePoint ℕ) := condition2
  propLogic134 _ _ _ Shared03.fact145 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h17 : Nonempty ℕ := condition1
  have _h18 : Nonempty (OnePoint ℕ) := condition2
  propLogic134 _ _ _ Shared03.fact135 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h21 : Nonempty ℕ := condition1
  have _h22 : Nonempty (OnePoint ℕ) := condition2
  propLogic134 _ _ _ Shared03.fact162 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact9 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic4 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h31 : Nonempty ℕ := condition1
  have _h32 : Nonempty (OnePoint ℕ) := condition2
  propLogic156 _ _ _ _ _ Shared03.fact148 Shared03.fact166 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h35 : Nonempty ℕ := condition1
  have _h36 : Nonempty (OnePoint ℕ) := condition2
  propLogic134 _ _ _ Shared03.fact150 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact17 : Countable (OnePoint ℕ) :=
  propLogic60 _ _ Shared03.fact143 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact18 : Countable (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact143 fact17 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact19 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h44 : Nonempty ℕ := condition1
  propLogic27 _ _ Shared02.fact96 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic75 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact22 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact161 Shared02.fact107 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact23 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact160 Shared02.fact109 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h54 : Nonempty ℕ := condition1
  have _h55 : Nonempty (OnePoint ℕ) := condition2
  propLogic157 _ _ _ Shared03.fact138 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h58 : Nonempty ℕ := condition1
  have _h59 : Nonempty (OnePoint ℕ) := condition2
  propLogic157 _ _ _ Shared03.fact142 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact152 Shared02.fact99 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact27 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact28 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact159 Shared02.fact103 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h68 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h68
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition30 : Nonempty (ℕ × OnePoint ℕ) := by
  have h71 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h71
  have h72 : Nonempty (OnePoint ℕ) := condition2
  let : Nonempty (OnePoint ℕ) := h72
  have h70 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h70
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h69 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h73 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared01.fact105 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  have _h76 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h77 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared01.fact103 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  have _h80 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h81 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared01.fact100 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  have _h84 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h85 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared01.fact88 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  have _h88 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h89 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared01.fact108 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact36 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  have _h92 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  propLogic158 _ _ _ _ Shared01.fact84 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact37 : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogic34 _ _ _ Shared03.fact156 Shared02.fact101 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact38 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic38 _ _ _ Shared01.fact82 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact39 : ¬(DiscreteTopology (sp3)) :=
  have _h100 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic72 _ _ Shared01.fact102 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic21 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp3)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact43 : ¬(PreconnectedSpace (sp3)) :=
  have _h109 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h110 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared01.fact95 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic84 _ _ _ fact43 fact39 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact45 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp3)) :=
  have _h115 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h116 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared01.fact101 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact46 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic12 _ _ _ fact38 fact45 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp3)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic12 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp3)))
private theorem fact48 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  have _h122 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h123 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic78 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact49 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic4 _ _ fact47 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h129 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic72 _ _ Shared01.fact106 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic22 _ _ fact50 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact53 : T1Space (sp3) :=
  propLogic38 _ _ _ Shared01.fact85 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact54 : T2Space (sp3) :=
  propLogic38 _ _ _ Shared01.fact84 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact55 : ¬(CompactSpace (sp3)) :=
  have _h139 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h140 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic83 _ _ _ fact24 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h143 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h144 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared01.fact104 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact57 : ¬(Finite (sp3)) :=
  have _h147 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h148 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared01.fact87 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact58 : T0Space (sp3) :=
  propLogic38 _ _ _ Shared01.fact107 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nontrivial TopologyByExample.SorgenfreyLine := by
  have h154 : Nontrivial TopologyByExample.SorgenfreyLine := inferInstance
  exact h154
private theorem fact60 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h155 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic29 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic78 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h161 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic23 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic4 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ fact63 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ fact62 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h169 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic15 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ fact66 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h174 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic30 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact69 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic78 _ _ _ fact68 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact70 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine := TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition71 : Nonempty TopologyByExample.SorgenfreyLine := by
  have h180 : Nonempty TopologyByExample.SorgenfreyLine := inferInstance
  exact h180
private theorem fact72 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SorgenfreyLine) :=
  have _h181 : Nonempty TopologyByExample.SorgenfreyLine := condition71
  propLogic20 _ _ _ _ _ Shared02.fact224 Shared02.fact227 Shared02.fact220 fact70 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact73 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic91 _ _ _ Shared02.fact224 fact72 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact74 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic78 _ _ _ fact73 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact75 : TotallyDisconnectedSpace TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ Shared02.fact228 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact76 : TotallyDisconnectedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic18 _ _ fact75 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition77 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h190 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h190
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition78 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h192 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h192
private theorem fact79 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h191 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h193 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition78
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact121 fact76 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact80 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact79 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition81 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h199 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h199
private theorem fact82 : ¬(PreconnectedSpace (sp2)) :=
  have _h200 : Nonempty TopologyByExample.OpenRigidDendrite := condition81
  have _h201 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition78
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact83 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact145 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact84 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic82 _ _ _ fact82 fact83 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact85 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
private theorem fact86 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SorgenfreyLine) :=
  propLogic2 _ _ fact85 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact87 : ¬(Subsingleton TopologyByExample.SorgenfreyLine) :=
  have _h212 : Nonempty TopologyByExample.SorgenfreyLine := condition71
  propLogic4 _ _ fact86 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact88 : ¬(DiscreteTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic24 _ _ fact87 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact89 : ¬(DiscreteTopology (sp2)) :=
  propLogic83 _ _ _ fact88 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact90 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic84 _ _ _ fact82 fact89 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact91 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h218 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h219 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition78
  propLogic85 _ _ _ _ Shared02.fact121 fact76 Shared02.fact136 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact92 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic81 _ _ _ Shared02.fact140 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact93 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h224 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h225 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition78
  propLogic86 _ _ _ _ Shared02.fact121 fact76 Shared02.fact138 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact94 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic4 _ _ fact92 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact95 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic18 _ _ Shared02.fact221 («conditional_rule.countable-power-separable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact96 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h232 : Nontrivial TopologyByExample.OpenRigidDendrite := condition77
  have _h233 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition78
  propLogic115 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact126 fact95 Shared02.fact121 fact76 Shared02.fact130 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact97 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ Shared03.fact275 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact98 : FirstCountableTopology (sp2) :=
  propLogic87 _ _ _ fact97 Shared01.fact110 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact99 : T0Space (sp2) :=
  propLogic87 _ _ _ Shared03.fact278 Shared01.fact118 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact100 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic83 _ _ _ Shared01.fact114 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact101 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic151 _ _ _ _ fact98 fact99 fact100 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp2)))
private theorem fact102 : T1Space (sp2) :=
  propLogic87 _ _ _ Shared03.fact281 Shared01.fact119 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact103 : T2Space (sp2) :=
  propLogic87 _ _ _ Shared03.fact280 Shared01.fact120 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact104 : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
private theorem fact105 : ¬(CompactSpace TopologyByExample.SorgenfreyLine) :=
  propLogic2 _ _ fact104 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact106 : ¬(CompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic17 _ _ fact105 («conditional_rule.countable-power-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact107 : ¬(CompactSpace (sp2)) :=
  propLogic83 _ _ _ fact106 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact108 : ¬(SecondCountableTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic17 _ _ Shared02.fact222 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact109 : ¬(Finite (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic2 _ _ fact108 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact110 : ¬(Finite (sp2)) :=
  propLogic83 _ _ _ fact109 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact111 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact33 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact112 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact113 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact114 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact115 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact116 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared01.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact117 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic28 _ _ _ Shared03.fact142 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact118 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem fact119 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact118 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem fact120 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic34 _ _ _ Shared03.fact151 fact119 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition121 : Nonempty (ℕ → ℕ) := by
  have h280 : Nonempty (ℕ → ℕ) := inferInstance
  exact h280
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition122 : Nonempty Prop := by
  have h284 : Nonempty Prop := inferInstance
  exact h284
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty (ℕ × Prop) := by
  have h283 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h283
  have h285 : Nonempty Prop := condition122
  let : Nonempty Prop := h285
  have h282 : Nonempty (ℕ × Prop) := inferInstance
  exact h282
private theorem fact124 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h281 : Nonempty (ℕ → ℕ) := condition121
  have _h286 : Nonempty (ℕ × Prop) := condition123
  propLogic95 _ _ _ fact117 fact120 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact125 : T0Space (ℕ × Prop) :=
  propLogic34 _ _ _ Shared03.fact159 Shared00.fact220 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact126 : T0Space ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic97 _ _ _ Shared01.fact4 fact125 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact127 : ¬(T1Space (ℕ × Prop)) :=
  have _h295 : Nonempty ℕ := condition1
  have _h296 : Nonempty Prop := condition122
  propLogic135 _ _ _ Shared00.fact221 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
private theorem fact128 : ¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact127 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact129 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic16 _ _ _ fact126 fact128 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact130 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h302 : Nonempty (ℕ → ℕ) := condition121
  have _h303 : Nonempty (ℕ × Prop) := condition123
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact131 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h307 : Nonempty ℕ := condition1
  have _h308 : Nonempty Prop := condition122
  propLogic135 _ _ _ Shared00.fact235 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
private theorem fact132 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact131 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact133 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic82 _ _ _ fact130 fact132 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact134 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic96 _ _ _ Shared01.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact135 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic84 _ _ _ fact130 fact134 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact136 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × Prop) :=
  propLogic34 _ _ _ Shared03.fact149 Shared00.fact230 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (Prop)))
private theorem fact137 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic39 _ _ _ Shared01.fact27 fact136 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact138 : TopologyByExample.ScatteredSpace (ℕ × Prop) :=
  propLogic34 _ _ _ Shared03.fact156 Shared00.fact233 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact139 : ¬(DiscreteTopology (ℕ × Prop)) :=
  have _h325 : Nonempty ℕ := condition1
  propLogic27 _ _ Shared00.fact229 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (Prop)))
private theorem fact140 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × Prop)) :=
  propLogic12 _ _ _ fact138 fact139 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (ℕ × Prop)))
private theorem fact141 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact140 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact142 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × Prop)) :=
  have _h331 : Nonempty ℕ := condition1
  have _h332 : Nonempty Prop := condition122
  propLogic134 _ _ _ Shared03.fact150 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (Prop)))
private theorem fact143 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ Shared01.fact29 fact142 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact144 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic4 _ _ fact141 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact145 : SecondCountableTopology (ℕ × Prop) :=
  propLogic34 _ _ _ Shared03.fact157 Shared00.fact234 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (Prop)))
private theorem fact146 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic159 _ _ _ _ _ _ _ Shared01.fact16 fact145 fact138 fact139 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact147 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h344 : Nonempty ℕ := condition1
  have _h345 : Nonempty Prop := condition122
  propLogic135 _ _ _ Shared00.fact224 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
private theorem fact148 : ¬(CompletelyRegularSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact147 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact149 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic2 _ _ fact148 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact150 : ¬(T2Space (ℕ × Prop)) :=
  have _h351 : Nonempty ℕ := condition1
  have _h352 : Nonempty Prop := condition122
  propLogic135 _ _ _ Shared00.fact227 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
private theorem fact151 : ¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact150 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact152 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic96 _ _ _ Shared01.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact153 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h359 : Nonempty ℕ := condition1
  have _h360 : Nonempty Prop := condition122
  propLogic135 _ _ _ Shared00.fact228 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
private theorem fact154 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ fact153 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact155 : ¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic96 _ _ _ Shared01.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition156 : Nonempty TopologyByExample.Appert := by
  have h366 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h366
private theorem fact157 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h367 : Nonempty TopologyByExample.Appert := condition156
  have _h368 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared00.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact158 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  have _h371 : Nonempty TopologyByExample.Appert := condition156
  have _h372 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared00.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact159 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h375 : Nonempty TopologyByExample.Appert := condition156
  have _h376 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared00.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact160 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h379 : Nonempty TopologyByExample.Appert := condition156
  have _h380 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared00.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact161 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h383 : Nonempty TopologyByExample.Appert := condition156
  have _h384 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic88 _ _ _ Shared00.fact33 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact162 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  have _h387 : Nonempty TopologyByExample.Appert := condition156
  propLogic158 _ _ _ _ Shared00.fact3 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact163 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic38 _ _ _ Shared00.fact1 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact164 : ¬(DiscreteTopology (sp5)) :=
  have _h393 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic72 _ _ Shared00.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact165 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic21 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact166 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact165 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact167 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact166 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact168 : ¬(PreconnectedSpace (sp5)) :=
  have _h402 : Nonempty TopologyByExample.Appert := condition156
  have _h403 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared00.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact169 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic84 _ _ _ fact168 fact164 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact170 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic38 _ _ _ Shared00.fact22 fact14 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact171 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic12 _ _ _ fact163 fact164 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact172 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h411 : Nonempty TopologyByExample.Appert := condition156
  have _h412 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic78 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact173 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact171 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact174 : Countable (sp5) :=
  propLogic38 _ _ _ Shared00.fact16 fact18 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact175 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic75 _ _ _ fact174 fact164 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp5)) (h2 := h2))
private theorem fact176 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact166 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact177 : T1Space (sp5) :=
  propLogic38 _ _ _ Shared00.fact4 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact178 : T2Space (sp5) :=
  propLogic38 _ _ _ Shared00.fact3 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact179 : ¬(CompactSpace (sp5)) :=
  have _h427 : Nonempty TopologyByExample.Appert := condition156
  have _h428 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared00.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact180 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h431 : Nonempty TopologyByExample.Appert := condition156
  have _h432 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared00.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact181 : ¬(Finite (sp5)) :=
  have _h435 : Nonempty TopologyByExample.Appert := condition156
  have _h436 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ Shared00.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact182 : T0Space (sp5) :=
  propLogic38 _ _ _ Shared00.fact32 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition183 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h442 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h442
private theorem fact184 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h441 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h443 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact3 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact185 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h446 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h447 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact5 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact186 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h450 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h451 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact6 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact187 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h454 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h455 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact7 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact188 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h458 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h459 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact8 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact189 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h462 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic149 _ _ _ _ fact23 Shared01.fact146 fact4 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact190 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic39 _ _ _ fact37 Shared01.fact140 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact191 : ¬(DiscreteTopology (sp4)) :=
  have _h468 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic72 _ _ fact19 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact192 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic21 _ _ _ fact190 fact191 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp4)))
private theorem fact193 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic2 _ _ fact192 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact194 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact193 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact195 : ¬(PreconnectedSpace (sp4)) :=
  have _h477 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h478 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic96 _ _ _ fact25 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact196 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic84 _ _ _ fact195 fact191 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact197 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic39 _ _ _ fact14 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact198 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic12 _ _ _ fact190 fact191 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp4)))
private theorem fact199 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h486 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h487 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic94 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic4 _ _ fact198 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact201 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h493 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic72 _ _ Shared01.fact144 («conditional_rule.product-separable-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact202 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic22 _ _ fact201 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact203 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic2 _ _ fact193 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact204 : T1Space (sp4) :=
  propLogic39 _ _ _ fact22 Shared01.fact147 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact205 : T2Space (sp4) :=
  propLogic39 _ _ _ fact23 Shared01.fact146 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact206 : ¬(CompactSpace (sp4)) :=
  have _h503 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h504 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic96 _ _ _ fact24 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact207 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h507 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h508 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic103 _ _ _ Shared01.fact143 («conditional_rule.product-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact208 : ¬(Finite (sp4)) :=
  have _h511 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h512 : Nonempty TopologyByExample.FortTwoToC.Space := condition183
  propLogic96 _ _ _ fact27 («conditional_rule.product-finite» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact209 : T0Space (sp4) :=
  propLogic39 _ _ _ fact28 Shared01.fact145 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact210 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic78 _ _ _ Shared03.fact155 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact211 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact147 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact212 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact145 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact213 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact135 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact214 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic78 _ _ _ Shared03.fact162 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition215 : Nontrivial TopologyByExample.FourPointCrown := by
  have h527 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h527
private theorem fact216 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h528 : Nontrivial TopologyByExample.FourPointCrown := condition215
  have _h529 : Nonempty ℕ := condition1
  propLogic106 _ _ _ _ _ Shared01.fact157 Shared03.fact165 Shared01.fact151 Shared03.fact139 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact217 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h532 : Nontrivial TopologyByExample.FourPointCrown := condition215
  have _h533 : Nonempty ℕ := condition1
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 Shared03.fact165 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact218 : T0Space (sp6) :=
  propLogic87 _ _ _ Shared01.fact152 Shared03.fact159 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact219 : ¬(T1Space (sp6)) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact220 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic16 _ _ _ fact218 fact219 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition221 : Nonempty TopologyByExample.FourPointCrown := by
  have h543 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h543
private theorem fact222 : ¬(PreconnectedSpace (sp6)) :=
  have _h544 : Nonempty TopologyByExample.FourPointCrown := condition221
  have _h545 : Nonempty ℕ := condition1
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact223 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact224 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic82 _ _ _ fact222 fact223 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact225 : ¬(DiscreteTopology (sp6)) :=
  propLogic81 _ _ _ Shared01.fact162 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact226 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic84 _ _ _ fact222 fact225 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact227 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic38 _ _ _ Shared01.fact163 Shared03.fact149 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact165 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact229 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic92 _ _ _ Shared01.fact164 Shared03.fact150 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact230 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic4 _ _ fact228 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact231 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic131 _ _ _ _ _ _ _ Shared01.fact168 Shared03.fact157 Shared01.fact167 Shared01.fact162 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact232 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact233 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact232 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact234 : ¬(T2Space (sp6)) :=
  propLogic81 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact235 : ¬(CompactSpace (sp6)) :=
  propLogic83 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact236 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact161 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact237 : ¬(Finite (sp6)) :=
  propLogic83 _ _ _ Shared03.fact134 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact238 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic100 _ _ _ Shared02.fact83 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact239 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic100 _ _ _ Shared02.fact74 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact240 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic100 _ _ _ Shared02.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact241 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic100 _ _ _ Shared02.fact65 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact242 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic100 _ _ _ Shared02.fact89 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition243 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h589 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h589
  have h590 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h589
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h590
  have h588 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h589
    let h_infinite := h590
    exact (inferInstance))
  exact h588
private theorem fact244 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h587 : Nontrivial TopologyByExample.FourPointCrown := condition215
  have _h591 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic101 _ _ _ _ _ Shared01.fact157 Shared02.fact92 Shared01.fact151 Shared02.fact70 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact245 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h594 : Nontrivial TopologyByExample.FourPointCrown := condition215
  have _h595 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic102 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact157 Shared02.fact92 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact246 : T0Space (sp0) :=
  propLogic97 _ _ _ Shared01.fact152 Shared02.fact86 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact247 : ¬(T1Space (sp0)) :=
  propLogic96 _ _ _ Shared01.fact153 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact248 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic16 _ _ _ fact246 fact247 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact249 : ¬(PreconnectedSpace (sp0)) :=
  have _h605 : Nonempty TopologyByExample.FourPointCrown := condition221
  have _h606 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact250 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact170 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact251 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic82 _ _ _ fact249 fact250 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact252 : ¬(DiscreteTopology (sp0)) :=
  propLogic96 _ _ _ Shared01.fact162 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact253 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic84 _ _ _ fact249 fact252 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact254 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic39 _ _ _ Shared01.fact163 Shared02.fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact255 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact165 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact256 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic105 _ _ _ Shared01.fact164 Shared02.fact78 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact257 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic4 _ _ fact255 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact258 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic103 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact259 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic22 _ _ fact258 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact260 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact156 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact261 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact260 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact262 : ¬(T2Space (sp0)) :=
  propLogic96 _ _ _ Shared01.fact160 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact263 : ¬(CompactSpace (sp0)) :=
  propLogic103 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact264 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic96 _ _ _ Shared01.fact161 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact265 : ¬(Finite (sp0)) :=
  propLogic103 _ _ _ Shared02.fact64 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact266 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact267 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact268 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact269 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact270 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition271 : Nontrivial (CofiniteTopology ℕ) := by
  have h651 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h651
  have h650 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h651
    exact (inferInstance))
  exact h650
private theorem fact272 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h652 : Nontrivial (CofiniteTopology ℕ) := condition271
  have _h653 : Nonempty ℕ := condition1
  propLogic106 _ _ _ _ _ Shared02.fact50 Shared03.fact165 Shared02.fact43 Shared03.fact139 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact273 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h656 : Nontrivial (CofiniteTopology ℕ) := condition271
  have _h657 : Nonempty ℕ := condition1
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 Shared03.fact165 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact274 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact273 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition275 : Nonempty (CofiniteTopology ℕ) := by
  have h664 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h664
  have h663 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h664
    exact (inferInstance))
  exact h663
private theorem fact276 : ¬(PreconnectedSpace (sp7)) :=
  have _h665 : Nonempty (CofiniteTopology ℕ) := condition275
  have _h666 : Nonempty ℕ := condition1
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact277 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact278 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic82 _ _ _ fact276 fact277 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact279 : ¬(DiscreteTopology (sp7)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact280 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic84 _ _ _ fact276 fact279 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact281 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic38 _ _ _ Shared02.fact55 Shared03.fact149 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact282 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic87 _ _ _ Shared02.fact54 Shared03.fact154 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact283 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic92 _ _ _ Shared02.fact56 Shared03.fact150 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact284 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic38 _ _ _ Shared02.fact36 Shared03.fact153 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact285 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic153 _ _ _ _ _ _ _ Shared02.fact45 Shared03.fact157 Shared02.fact44 Shared02.fact40 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact286 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact287 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact286 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact288 : T1Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact37 Shared03.fact161 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact289 : ¬(T2Space (sp7)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact290 : ¬(CompactSpace (sp7)) :=
  propLogic83 _ _ _ Shared03.fact138 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact291 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact292 : ¬(Finite (sp7)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact293 : T0Space (sp7) :=
  propLogic87 _ _ _ Shared02.fact38 Shared03.fact159 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact294 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic88 _ _ _ Shared02.fact59 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact295 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact52 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact296 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact51 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact297 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact41 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact298 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic88 _ _ _ Shared02.fact61 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact299 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h712 : Nontrivial (CofiniteTopology ℕ) := condition271
  have _h713 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic106 _ _ _ _ _ Shared02.fact50 Shared02.fact92 Shared02.fact43 Shared02.fact70 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact300 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h716 : Nontrivial (CofiniteTopology ℕ) := condition271
  have _h717 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic79 _ _ _ _ _ _ _ _ _ _ _ Shared02.fact50 Shared02.fact92 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact301 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic2 _ _ fact300 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact302 : ¬(PreconnectedSpace (sp1)) :=
  have _h723 : Nonempty (CofiniteTopology ℕ) := condition275
  have _h724 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition243
  propLogic80 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact303 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact62 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact304 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic82 _ _ _ fact302 fact303 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact305 : ¬(DiscreteTopology (sp1)) :=
  propLogic81 _ _ _ Shared02.fact40 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact306 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic84 _ _ _ fact302 fact305 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact307 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact55 Shared02.fact76 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact308 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic87 _ _ _ Shared02.fact54 Shared02.fact82 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact309 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic92 _ _ _ Shared02.fact56 Shared02.fact78 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact310 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic38 _ _ _ Shared02.fact36 Shared02.fact81 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact311 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact85 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact312 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic22 _ _ fact311 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact313 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact49 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact314 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact313 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact315 : T1Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact37 Shared02.fact88 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact316 : ¬(T2Space (sp1)) :=
  propLogic81 _ _ _ Shared02.fact57 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact317 : ¬(CompactSpace (sp1)) :=
  propLogic83 _ _ _ Shared02.fact69 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact318 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic81 _ _ _ Shared02.fact58 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact319 : ¬(Finite (sp1)) :=
  propLogic81 _ _ _ Shared02.fact53 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact320 : T0Space (sp1) :=
  propLogic87 _ _ _ Shared02.fact38 Shared02.fact86 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared03.fact155, Shared03.fact147, Shared03.fact145, Shared03.fact135, Shared03.fact162, Shared03.fact139, Shared03.fact148, Shared03.fact137, fact0, Shared03.fact166, Shared03.fact149, Shared03.fact154, Shared03.fact150, Shared03.fact153, Shared03.fact144, Shared03.fact136, Shared03.fact161, Shared03.fact160, Shared03.fact138, Shared03.fact142, Shared03.fact152, Shared03.fact133, Shared03.fact134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared03.fact155) (dec_false Shared03.fact147) (dec_false Shared03.fact145) (dec_false Shared03.fact135) (dec_false Shared03.fact162) (dec_true Shared03.fact139) (dec_true Shared03.fact148) (dec_true Shared03.fact137) (dec_true fact0) (dec_false Shared03.fact166) (dec_true Shared03.fact149) (dec_true Shared03.fact154) (dec_false Shared03.fact150) (dec_true Shared03.fact153) (dec_true Shared03.fact144) (dec_true Shared03.fact136) (dec_true Shared03.fact161) (dec_true Shared03.fact160) (dec_false Shared03.fact138) (dec_false Shared03.fact142) (dec_true Shared03.fact152) (dec_true Shared03.fact133) (dec_false Shared03.fact134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact159, realises26⟩
-- 00000000001000001100100: discrete-naturals-times-opc-discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness58 : (¬(TopologyByExample.RigidSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ)) ∧ (¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ))) ∧ (T1Space (ℕ × OnePoint ℕ)) ∧ (T2Space (ℕ × OnePoint ℕ)) ∧ (¬(CompactSpace (ℕ × OnePoint ℕ))) ∧ (¬(PreconnectedSpace (ℕ × OnePoint ℕ))) ∧ (TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ)) ∧ (¬(DiscreteTopology (ℕ × OnePoint ℕ))) ∧ (¬(Finite (ℕ × OnePoint ℕ))) := ⟨fact3, fact5, fact6, fact7, fact8, fact4, fact10, fact11, fact12, fact13, fact14, fact9, fact15, fact16, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact19, fact27⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises58 : Core.studyRow (ℕ × OnePoint ℕ) = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  Core.mk_realises 1246208 (dec_false fact3) (dec_false fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact4) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_true fact14) (dec_false fact9) (dec_false fact15) (dec_false fact16) (dec_false fact20) (dec_false fact21) (dec_true fact22) (dec_true fact23) (dec_false fact24) (dec_false fact25) (dec_true fact26) (dec_false fact19) (dec_false fact27)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow58 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1246208 : Nat).testBit i.val) :=
  ⟨(ℕ × OnePoint ℕ), inferInstance, fact28, realises58⟩
-- 00000000000000101100000: product(closed-ordinal-c-plus, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact36, fact40, fact41, fact42, fact44, fact46, fact47, fact48, fact49, fact51, fact52, fact53, fact54, fact55, fact43, fact56, fact39, fact57⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (212992 : Nat).testBit i.val) :=
  Core.mk_realises 212992 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact49) (dec_true fact51) (dec_false fact52) (dec_true fact53) (dec_true fact54) (dec_false fact55) (dec_false fact43) (dec_false fact56) (dec_false fact39) (dec_false fact57)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)), inferInstance, fact58, realises85⟩
-- 00000000000010001100000: sum(open-rigid-dendrite, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact61, fact64, fact65, fact67, fact69, fact74, fact79, fact80, fact84, fact90, fact91, fact92, fact93, fact94, fact96, fact101, fact102, fact103, fact107, fact82, fact100, fact89, fact110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (200704 : Nat).testBit i.val) :=
  Core.mk_realises 200704 (dec_false fact61) (dec_false fact64) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact80) (dec_false fact84) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_true fact93) (dec_false fact94) (dec_false fact96) (dec_false fact101) (dec_true fact102) (dec_true fact103) (dec_false fact107) (dec_false fact82) (dec_false fact100) (dec_false fact89) (dec_false fact110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact99, realises87⟩
-- 00000000001000000000000: sum(baire-space, countable-sum-sierpinski)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop)))) := ⟨fact111, fact112, fact113, fact114, fact115, fact116, fact124, fact129, fact133, fact135, fact137, fact141, fact143, fact144, fact146, fact149, fact128, fact151, fact152, fact130, fact154, fact134, fact155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → ℕ) ⊕ (ℕ × Prop)) = (fun i ↦ (1024 : Nat).testBit i.val) :=
  Core.mk_realises 1024 (dec_false fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact124) (dec_false fact129) (dec_false fact133) (dec_false fact135) (dec_true fact137) (dec_false fact141) (dec_false fact143) (dec_false fact144) (dec_false fact146) (dec_false fact149) (dec_false fact128) (dec_false fact151) (dec_false fact152) (dec_false fact130) (dec_false fact154) (dec_false fact134) (dec_false fact155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1024 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℕ × Prop)), inferInstance, fact126, realises92⟩
-- 00000000001000001100000: product(appert-space, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) := ⟨fact157, fact158, fact159, fact160, fact161, fact162, fact165, fact166, fact167, fact169, fact170, fact171, fact172, fact173, fact175, fact176, fact177, fact178, fact179, fact168, fact180, fact164, fact181⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)) = (fun i ↦ (197632 : Nat).testBit i.val) :=
  Core.mk_realises 197632 (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact169) (dec_true fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact175) (dec_false fact176) (dec_true fact177) (dec_true fact178) (dec_false fact179) (dec_false fact168) (dec_false fact180) (dec_false fact164) (dec_false fact181)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)), inferInstance, fact182, realises94⟩
-- 00000000001000101100000: product(discrete-naturals-times-opc-discrete-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact184, fact185, fact186, fact187, fact188, fact189, fact192, fact193, fact194, fact196, fact197, fact198, fact199, fact200, fact202, fact203, fact204, fact205, fact206, fact195, fact207, fact191, fact208⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (214016 : Nat).testBit i.val) :=
  Core.mk_realises 214016 (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact196) (dec_true fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact202) (dec_false fact203) (dec_true fact204) (dec_true fact205) (dec_false fact206) (dec_false fact195) (dec_false fact207) (dec_false fact191) (dec_false fact208)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214016 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)), inferInstance, fact209, realises97⟩
-- 00000100001000000000000: sum(four-point-crown, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness136 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) := ⟨fact210, fact211, fact212, fact213, fact214, fact216, fact217, fact220, fact224, fact226, fact227, fact228, fact229, fact230, fact231, fact233, fact219, fact234, fact235, fact222, fact236, fact225, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises136 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ)) = (fun i ↦ (1056 : Nat).testBit i.val) :=
  Core.mk_realises 1056 (dec_false fact210) (dec_false fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_true fact216) (dec_false fact217) (dec_false fact220) (dec_false fact224) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact233) (dec_false fact219) (dec_false fact234) (dec_false fact235) (dec_false fact222) (dec_false fact236) (dec_false fact225) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow136 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ)), inferInstance, fact218, realises136⟩
-- 00000100001000100000000: sum(four-point-crown, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact238, fact239, fact240, fact241, fact242, fact244, fact245, fact248, fact251, fact253, fact254, fact255, fact256, fact257, fact259, fact261, fact247, fact262, fact263, fact249, fact264, fact252, fact265⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (17440 : Nat).testBit i.val) :=
  Core.mk_realises 17440 (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact242) (dec_true fact244) (dec_false fact245) (dec_false fact248) (dec_false fact251) (dec_false fact253) (dec_true fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact259) (dec_false fact261) (dec_false fact247) (dec_false fact262) (dec_false fact263) (dec_false fact249) (dec_false fact264) (dec_false fact252) (dec_false fact265)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact246, realises139⟩
-- 00000100001101001000000: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness155 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact266, fact267, fact268, fact269, fact270, fact272, fact273, fact274, fact278, fact280, fact281, fact282, fact283, fact284, fact285, fact287, fact288, fact289, fact290, fact276, fact291, fact279, fact292⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises155 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (76832 : Nat).testBit i.val) :=
  Core.mk_realises 76832 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact272) (dec_false fact273) (dec_false fact274) (dec_false fact278) (dec_false fact280) (dec_true fact281) (dec_true fact282) (dec_false fact283) (dec_true fact284) (dec_false fact285) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact276) (dec_false fact291) (dec_false fact279) (dec_false fact292)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow155 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact293, realises155⟩
-- 00000100001101101000000: sum(cofinite-naturals, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact304, fact306, fact307, fact308, fact309, fact310, fact312, fact314, fact315, fact316, fact317, fact302, fact318, fact305, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (93216 : Nat).testBit i.val) :=
  Core.mk_realises 93216 (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_true fact299) (dec_false fact300) (dec_false fact301) (dec_false fact304) (dec_false fact306) (dec_true fact307) (dec_true fact308) (dec_false fact309) (dec_true fact310) (dec_true fact312) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact302) (dec_false fact318) (dec_false fact305) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact320, realises157⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
