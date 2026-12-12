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
public import TopologyByExample.Spaces.PseudoArc
public import TopologyByExample.Spaces.RightOrderOmegaOneTailSpaces
public import TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Spaces.SimpleProducts
import TopologyByExample.Spaces.SorgenfreyHomogeneous
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.SplitIntervalPseudoArc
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
private noncomputable abbrev sp0 := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)
private noncomputable abbrev sp1 := (TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp2 := (CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)
private noncomputable abbrev sp3 := (TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev sp4 := (ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)
private noncomputable abbrev sp5 := (TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)
private noncomputable abbrev sp6 := (ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)
private noncomputable abbrev sp7 := (ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp8 := (TopologyByExample.Appert) × (ℕ × OnePoint ℕ)
private theorem fact0 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic0 _ _ Shared03.fact22 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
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
  propLogic149 _ _ _ Shared03.fact44 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h13 : Nonempty ℕ := condition1
  have _h14 : Nonempty (OnePoint ℕ) := condition2
  propLogic149 _ _ _ Shared03.fact34 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h17 : Nonempty ℕ := condition1
  have _h18 : Nonempty (OnePoint ℕ) := condition2
  propLogic149 _ _ _ Shared03.fact24 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h21 : Nonempty ℕ := condition1
  have _h22 : Nonempty (OnePoint ℕ) := condition2
  propLogic149 _ _ _ Shared03.fact51 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact9 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic9 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic9 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h31 : Nonempty ℕ := condition1
  have _h32 : Nonempty (OnePoint ℕ) := condition2
  propLogic169 _ _ _ _ _ Shared03.fact37 Shared03.fact55 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h35 : Nonempty ℕ := condition1
  have _h36 : Nonempty (OnePoint ℕ) := condition2
  propLogic149 _ _ _ Shared03.fact39 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact17 : Countable (OnePoint ℕ) :=
  propLogic27 _ _ Shared03.fact32 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact18 : Countable (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact32 fact17 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact19 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h44 : Nonempty ℕ := condition1
  propLogic11 _ _ Shared00.fact162 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic29 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic9 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact22 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact50 Shared00.fact167 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact23 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact49 Shared00.fact169 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h54 : Nonempty ℕ := condition1
  have _h55 : Nonempty (OnePoint ℕ) := condition2
  propLogic170 _ _ _ Shared03.fact27 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h58 : Nonempty ℕ := condition1
  have _h59 : Nonempty (OnePoint ℕ) := condition2
  propLogic170 _ _ _ Shared03.fact31 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact41 Shared00.fact164 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact27 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact28 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact48 Shared00.fact166 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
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
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h69 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h73 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact238 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  have _h76 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h77 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact236 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h80 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h81 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact233 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h84 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h85 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact221 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h88 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h89 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact241 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact36 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  have _h92 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  propLogic171 _ _ _ _ Shared02.fact217 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact37 : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogic23 _ _ _ Shared03.fact45 Shared00.fact165 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact38 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic19 _ _ _ Shared02.fact215 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact39 : ¬(DiscreteTopology (sp5)) :=
  have _h100 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic55 _ _ Shared02.fact235 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic22 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic9 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact41 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact43 : ¬(PreconnectedSpace (sp5)) :=
  have _h109 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h110 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact228 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic92 _ _ _ fact43 fact39 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact45 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp5)) :=
  have _h115 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h116 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact234 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact46 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  propLogic15 _ _ _ fact38 fact45 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp5)))
private theorem fact47 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic15 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact48 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h122 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h123 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact49 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact47 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact50 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h129 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic55 _ _ Shared02.fact239 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact51 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic66 _ _ fact50 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact52 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic9 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact53 : T1Space (sp5) :=
  propLogic19 _ _ _ Shared02.fact218 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact54 : T2Space (sp5) :=
  propLogic19 _ _ _ Shared02.fact217 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact55 : ¬(CompactSpace (sp5)) :=
  have _h139 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h140 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic91 _ _ _ fact24 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact56 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h143 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h144 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact237 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact57 : ¬(Finite (sp5)) :=
  have _h147 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition29
  have _h148 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact220 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact58 : T0Space (sp5) :=
  propLogic19 _ _ _ Shared02.fact240 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition59 : Nontrivial TopologyByExample.SorgenfreyLine := by
  have h154 : Nontrivial TopologyByExample.SorgenfreyLine := inferInstance
  exact h154
private theorem fact60 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h155 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic68 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact61 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic86 _ _ _ fact60 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact62 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h161 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic67 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact63 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic2 _ _ fact62 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ fact63 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ fact62 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h169 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact67 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ fact66 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact68 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h174 : Nontrivial TopologyByExample.SorgenfreyLine := condition59
  propLogic69 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact69 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic86 _ _ _ fact68 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact70 : T2Space TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instT2Space
private theorem fact71 : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
private theorem fact72 : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.homogeneousSpace
private theorem fact73 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine := TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition74 : Nonempty TopologyByExample.SorgenfreyLine := by
  have h180 : Nonempty TopologyByExample.SorgenfreyLine := inferInstance
  exact h180
private theorem fact75 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SorgenfreyLine) :=
  have _h181 : Nonempty TopologyByExample.SorgenfreyLine := condition74
  propLogic65 _ _ _ _ _ fact70 fact71 fact72 fact73 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact76 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic99 _ _ _ fact70 fact75 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact77 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic86 _ _ _ fact76 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact78 : T1Space TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ fact70 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact79 : T0Space TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ fact78 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact80 : TotallySeparatedSpace TopologyByExample.SorgenfreyLine :=
  propLogic13 _ _ _ fact71 fact79 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact81 : TotallyDisconnectedSpace TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ fact80 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact82 : TotallyDisconnectedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact81 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition83 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h196 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h196
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition84 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h198 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h198
private theorem fact85 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h197 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  have _h199 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact230 fact82 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact86 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic9 _ _ fact85 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h205 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h205
private theorem fact88 : ¬(PreconnectedSpace (sp3)) :=
  have _h206 : Nonempty TopologyByExample.OpenRigidDendrite := condition87
  have _h207 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact89 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact90 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic90 _ _ _ fact88 fact89 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact91 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
private theorem fact92 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SorgenfreyLine) :=
  propLogic9 _ _ fact91 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact93 : ¬(Subsingleton TopologyByExample.SorgenfreyLine) :=
  have _h218 : Nonempty TopologyByExample.SorgenfreyLine := condition74
  propLogic2 _ _ fact92 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact94 : ¬(DiscreteTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic3 _ _ fact93 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact95 : ¬(DiscreteTopology (sp3)) :=
  propLogic91 _ _ _ fact94 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact96 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic92 _ _ _ fact88 fact95 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact97 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h224 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  have _h225 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic93 _ _ _ _ Shared03.fact230 fact82 Shared03.fact245 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact98 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact99 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h230 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  have _h231 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic94 _ _ _ _ Shared03.fact230 fact82 Shared03.fact247 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact100 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact101 : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instSeparableSpace
private theorem fact102 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact101 («conditional_rule.countable-power-separable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact103 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h238 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  have _h239 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic118 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact235 fact102 Shared03.fact230 fact82 Shared03.fact239 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact104 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogic7 _ _ Shared03.fact234 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact105 : FirstCountableTopology TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instFirstCountableTopology
private theorem fact106 : FirstCountableTopology (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact105 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact107 : FirstCountableTopology (sp3) :=
  propLogic95 _ _ _ fact104 fact106 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact108 : T0Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact79 («conditional_rule.countable-power-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact109 : T0Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact251 fact108 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact110 : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology
private theorem fact111 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SorgenfreyLine) :=
  propLogic30 _ _ _ fact101 fact110 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact112 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic6 _ _ fact111 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact113 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic91 _ _ _ fact112 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact114 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic172 _ _ _ _ fact107 fact109 fact113 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp3)))
private theorem fact115 : T1Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact78 («conditional_rule.countable-power-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact116 : T1Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact231 fact115 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact117 : T2Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact70 («conditional_rule.countable-power-t2» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact118 : T2Space (sp3) :=
  propLogic95 _ _ _ Shared03.fact226 fact117 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact119 : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
private theorem fact120 : ¬(CompactSpace TopologyByExample.SorgenfreyLine) :=
  propLogic9 _ _ fact119 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact121 : ¬(CompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic6 _ _ fact120 («conditional_rule.countable-power-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact122 : ¬(CompactSpace (sp3)) :=
  propLogic91 _ _ _ fact121 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact123 : ¬(SecondCountableTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic6 _ _ fact110 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact124 : ¬(Finite (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic9 _ _ fact123 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact125 : ¬(Finite (sp3)) :=
  propLogic91 _ _ _ fact124 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact126 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact127 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact128 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact129 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact130 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact131 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic102 _ _ _ Shared00.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact132 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem fact133 : LocallyConnectedSpace Prop :=
  propLogic7 _ _ fact132 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem fact134 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic23 _ _ _ Shared03.fact40 fact133 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty (ℕ → ℕ) := by
  have h296 : Nonempty (ℕ → ℕ) := inferInstance
  exact h296
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition136 : Nonempty Prop := by
  have h300 : Nonempty Prop := inferInstance
  exact h300
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition137 : Nonempty (ℕ × Prop) := by
  have h299 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h299
  have h301 : Nonempty Prop := condition136
  let : Nonempty Prop := h301
  have h298 : Nonempty (ℕ × Prop) := inferInstance
  exact h298
private theorem fact138 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h297 : Nonempty (ℕ → ℕ) := condition135
  have _h302 : Nonempty (ℕ × Prop) := condition137
  propLogic107 _ _ _ Shared00.fact31 fact134 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact139 : T0Space (ℕ × Prop) :=
  propLogic23 _ _ _ Shared03.fact48 Shared00.fact293 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact140 : T0Space ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic105 _ _ _ Shared00.fact4 fact139 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact141 : ¬(T1Space (ℕ × Prop)) :=
  have _h311 : Nonempty ℕ := condition1
  have _h312 : Nonempty Prop := condition136
  propLogic150 _ _ _ Shared00.fact294 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
private theorem fact142 : ¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact141 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact143 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic5 _ _ _ fact140 fact142 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact144 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h318 : Nonempty (ℕ → ℕ) := condition135
  have _h319 : Nonempty (ℕ × Prop) := condition137
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact145 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h323 : Nonempty ℕ := condition1
  have _h324 : Nonempty Prop := condition136
  propLogic150 _ _ _ Shared00.fact309 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
private theorem fact146 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact145 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact147 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic90 _ _ _ fact144 fact146 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact148 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic104 _ _ _ Shared00.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact149 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ fact144 fact148 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact150 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × Prop) :=
  propLogic23 _ _ _ Shared03.fact38 Shared00.fact303 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (Prop)))
private theorem fact151 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic80 _ _ _ Shared00.fact27 fact150 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact152 : TopologyByExample.ScatteredSpace (ℕ × Prop) :=
  propLogic23 _ _ _ Shared03.fact45 Shared00.fact306 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact153 : ¬(DiscreteTopology (ℕ × Prop)) :=
  have _h341 : Nonempty ℕ := condition1
  propLogic11 _ _ Shared00.fact302 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (Prop)))
private theorem fact154 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × Prop)) :=
  propLogic15 _ _ _ fact152 fact153 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (ℕ × Prop)))
private theorem fact155 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact154 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact156 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × Prop)) :=
  have _h347 : Nonempty ℕ := condition1
  have _h348 : Nonempty Prop := condition136
  propLogic149 _ _ _ Shared03.fact39 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (Prop)))
private theorem fact157 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic106 _ _ _ Shared00.fact29 fact156 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact158 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × Prop)) :=
  propLogic2 _ _ fact154 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ × Prop)))
private theorem fact159 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact158 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact160 : SecondCountableTopology (ℕ × Prop) :=
  propLogic23 _ _ _ Shared03.fact46 Shared00.fact307 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (Prop)))
private theorem fact161 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic173 _ _ _ _ _ _ _ Shared00.fact16 fact160 fact152 fact153 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact162 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h362 : Nonempty ℕ := condition1
  have _h363 : Nonempty Prop := condition136
  propLogic150 _ _ _ Shared00.fact297 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
private theorem fact163 : ¬(CompletelyRegularSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact162 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact164 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic9 _ _ fact163 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact165 : ¬(T2Space (ℕ × Prop)) :=
  have _h369 : Nonempty ℕ := condition1
  have _h370 : Nonempty Prop := condition136
  propLogic150 _ _ _ Shared00.fact300 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
private theorem fact166 : ¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact165 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact167 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic104 _ _ _ Shared00.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact168 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h377 : Nonempty ℕ := condition1
  have _h378 : Nonempty Prop := condition136
  propLogic150 _ _ _ Shared00.fact301 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
private theorem fact169 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic113 _ _ _ fact168 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact170 : ¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic104 _ _ _ Shared00.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition171 : Nonempty TopologyByExample.Appert := by
  have h384 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h384
private theorem fact172 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h385 : Nonempty TopologyByExample.Appert := condition171
  have _h386 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact173 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h389 : Nonempty TopologyByExample.Appert := condition171
  have _h390 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact174 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h393 : Nonempty TopologyByExample.Appert := condition171
  have _h394 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact175 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h397 : Nonempty TopologyByExample.Appert := condition171
  have _h398 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact176 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h401 : Nonempty TopologyByExample.Appert := condition171
  have _h402 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic96 _ _ _ Shared02.fact34 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact177 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  have _h405 : Nonempty TopologyByExample.Appert := condition171
  propLogic171 _ _ _ _ Shared02.fact3 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact178 : TopologyByExample.ScatteredSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact1 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact179 : ¬(DiscreteTopology (sp8)) :=
  have _h411 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic55 _ _ Shared02.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact180 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic22 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp8)))
private theorem fact181 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic9 _ _ fact180 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact182 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact181 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact183 : ¬(PreconnectedSpace (sp8)) :=
  have _h420 : Nonempty TopologyByExample.Appert := condition171
  have _h421 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact184 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic92 _ _ _ fact183 fact179 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact185 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic19 _ _ _ Shared02.fact22 fact14 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact186 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic15 _ _ _ fact178 fact179 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp8)))
private theorem fact187 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h429 : Nonempty TopologyByExample.Appert := condition171
  have _h430 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact188 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact186 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact189 : Countable (sp8) :=
  propLogic19 _ _ _ Shared02.fact16 fact18 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact190 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp8)) :=
  propLogic29 _ _ _ fact189 fact179 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp8)) (h2 := h2))
private theorem fact191 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic9 _ _ fact181 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact192 : T1Space (sp8) :=
  propLogic19 _ _ _ Shared02.fact4 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact193 : T2Space (sp8) :=
  propLogic19 _ _ _ Shared02.fact3 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact194 : ¬(CompactSpace (sp8)) :=
  have _h445 : Nonempty TopologyByExample.Appert := condition171
  have _h446 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact195 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h449 : Nonempty TopologyByExample.Appert := condition171
  have _h450 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact196 : ¬(Finite (sp8)) :=
  have _h453 : Nonempty TopologyByExample.Appert := condition171
  have _h454 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic89 _ _ _ Shared02.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact197 : T0Space (sp8) :=
  propLogic19 _ _ _ Shared02.fact33 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition198 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h460 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h460
private theorem fact199 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  have _h459 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h461 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact3 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact200 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  have _h464 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h465 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact5 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact201 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  have _h468 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h469 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact6 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact202 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  have _h472 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h473 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact7 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact203 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  have _h476 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h477 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact8 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact204 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp7)) :=
  have _h480 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic123 _ _ _ _ fact23 Shared03.fact123 fact4 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact205 : TopologyByExample.ScatteredSpace (sp7) :=
  propLogic80 _ _ _ fact37 Shared03.fact120 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact206 : ¬(DiscreteTopology (sp7)) :=
  have _h486 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic55 _ _ fact19 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact207 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  propLogic22 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp7)))
private theorem fact208 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic9 _ _ fact207 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact209 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact208 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact210 : ¬(PreconnectedSpace (sp7)) :=
  have _h495 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h496 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic104 _ _ _ fact25 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact211 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic92 _ _ _ fact210 fact206 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact212 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic80 _ _ _ fact14 Shared03.fact134 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact213 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  propLogic15 _ _ _ fact205 fact206 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp7)))
private theorem fact214 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  have _h504 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h505 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic102 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact215 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact216 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  have _h511 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic55 _ _ Shared03.fact145 («conditional_rule.product-separable-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact217 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic66 _ _ fact216 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7)) (h1 := h1))
private theorem fact218 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic9 _ _ fact208 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp7)))
private theorem fact219 : T1Space (sp7) :=
  propLogic80 _ _ _ fact22 Shared03.fact124 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact220 : T2Space (sp7) :=
  propLogic80 _ _ _ fact23 Shared03.fact123 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact221 : ¬(CompactSpace (sp7)) :=
  have _h521 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h522 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic104 _ _ _ fact24 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact222 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h525 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h526 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic113 _ _ _ Shared03.fact140 («conditional_rule.product-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact223 : ¬(Finite (sp7)) :=
  have _h529 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h530 : Nonempty TopologyByExample.FortTwoToC.Space := condition198
  propLogic104 _ _ _ fact27 («conditional_rule.product-finite» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact224 : T0Space (sp7) :=
  propLogic80 _ _ _ fact28 Shared03.fact147 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h535 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h535
private theorem fact226 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h536 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h537 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact76 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact227 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h540 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h541 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact68 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact228 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h544 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h545 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact62 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact229 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h548 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h549 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact36 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact230 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h552 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h553 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact82 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact231 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h556 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic123 _ _ _ _ Shared02.fact46 fact117 Shared02.fact53 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact232 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact72 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact233 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact50 fact232 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact234 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic13 _ _ _ fact80 fact72 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact235 : TopologyByExample.BihomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ fact234 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact236 : TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact235 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact237 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact39 fact236 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact238 : TotallySeparatedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact80 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact239 : TotallySeparatedSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact86 fact238 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact240 : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) :=
  propLogic13 _ _ _ fact239 fact233 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp4)))
private theorem fact241 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h577 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h578 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic124 _ _ _ _ _ Shared02.fact50 Shared02.fact87 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact242 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact243 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact69 fact242 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact244 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact232 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact245 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact75 fact244 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact246 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h589 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h590 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic102 _ _ _ Shared02.fact71 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact247 : ZeroDimensionalSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact71 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact248 : ZeroDimensionalSpace (sp4) :=
  propLogic80 _ _ _ Shared02.fact48 fact247 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact249 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic13 _ _ _ fact248 fact245 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp4)))
private theorem fact250 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h600 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic55 _ _ Shared02.fact60 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact251 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic66 _ _ fact250 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact252 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic7 _ _ Shared02.fact44 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact253 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic1 _ _ fact252 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact254 : FirstCountableTopology (sp4) :=
  propLogic80 _ _ _ fact253 fact106 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact255 : T0Space (sp4) :=
  propLogic80 _ _ _ Shared02.fact79 fact108 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact256 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h613 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h614 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic113 _ _ _ fact112 («conditional_rule.product-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact257 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic172 _ _ _ _ fact254 fact255 fact256 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp4)))
private theorem fact258 : T1Space (sp4) :=
  propLogic80 _ _ _ Shared02.fact81 fact115 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact259 : T2Space (sp4) :=
  propLogic80 _ _ _ Shared02.fact46 fact117 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact260 : ¬(CompactSpace (sp4)) :=
  have _h622 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h623 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic104 _ _ _ Shared02.fact43 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact261 : ¬(PreconnectedSpace (sp4)) :=
  have _h626 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h627 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic104 _ _ _ Shared02.fact56 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact262 : ¬(DiscreteTopology (sp4)) :=
  have _h630 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic55 _ _ Shared02.fact63 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact263 : ¬(Finite (sp4)) :=
  have _h633 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition225
  have _h634 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition84
  propLogic104 _ _ _ Shared02.fact67 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact264 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic96 _ _ _ Shared03.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact265 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ Shared03.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact266 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ Shared03.fact67 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact267 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ Shared03.fact59 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact268 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic96 _ _ _ Shared03.fact83 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h648 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h648
  have h649 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h648
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h649
  have h647 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h648
    let h_infinite := h649
    exact (inferInstance))
  exact h647
private theorem fact270 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h650 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  have _h651 : Nonempty TopologyByExample.OpenRigidDendrite := condition87
  propLogic122 _ _ _ _ _ Shared03.fact57 Shared03.fact64 Shared03.fact227 Shared03.fact246 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact271 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h654 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  have _h655 : Nontrivial TopologyByExample.OpenRigidDendrite := condition83
  propLogic98 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact86 Shared03.fact230 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact272 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic9 _ _ fact271 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact273 : ¬(PreconnectedSpace (sp0)) :=
  have _h661 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  have _h662 : Nonempty TopologyByExample.OpenRigidDendrite := condition87
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact274 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic91 _ _ _ Shared03.fact255 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact275 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact273 fact274 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact276 : ¬(DiscreteTopology (sp0)) :=
  propLogic91 _ _ _ Shared03.fact244 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact277 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic92 _ _ _ fact273 fact276 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact278 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h672 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  have _h673 : Nonempty TopologyByExample.OpenRigidDendrite := condition87
  propLogic129 _ _ _ _ Shared03.fact57 Shared03.fact246 Shared03.fact245 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact279 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic91 _ _ _ Shared03.fact249 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact280 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h678 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  have _h679 : Nonempty TopologyByExample.OpenRigidDendrite := condition87
  propLogic109 _ _ _ _ Shared03.fact57 Shared03.fact247 Shared03.fact246 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact281 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ Shared03.fact250 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact283 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic66 _ _ fact282 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact284 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic9 _ _ fact272 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact285 : T1Space (sp0) :=
  propLogic95 _ _ _ Shared03.fact82 Shared03.fact231 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact286 : T2Space (sp0) :=
  propLogic95 _ _ _ Shared03.fact81 Shared03.fact226 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact287 : ¬(CompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact288 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic95 _ _ _ Shared03.fact74 Shared03.fact248 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact289 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact290 : T0Space (sp0) :=
  propLogic95 _ _ _ Shared03.fact80 Shared03.fact251 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact291 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic110 _ _ _ Shared03.fact77 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact292 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared03.fact68 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact293 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared03.fact67 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact294 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared03.fact59 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact295 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic110 _ _ _ Shared03.fact83 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition296 : Nontrivial TopologyByExample.FourPointCrown := by
  have h712 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h712
private theorem fact297 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h713 : Nontrivial TopologyByExample.FourPointCrown := condition296
  have _h714 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic111 _ _ _ _ _ Shared00.fact147 Shared03.fact86 Shared00.fact141 Shared03.fact64 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact298 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h717 : Nontrivial TopologyByExample.FourPointCrown := condition296
  have _h718 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic112 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact147 Shared03.fact86 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact299 : T0Space (sp1) :=
  propLogic105 _ _ _ Shared00.fact142 Shared03.fact80 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact300 : ¬(T1Space (sp1)) :=
  propLogic104 _ _ _ Shared00.fact143 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact301 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic5 _ _ _ fact299 fact300 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition302 : Nonempty TopologyByExample.FourPointCrown := by
  have h728 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h728
private theorem fact303 : ¬(PreconnectedSpace (sp1)) :=
  have _h729 : Nonempty TopologyByExample.FourPointCrown := condition302
  have _h730 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact304 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic104 _ _ _ Shared00.fact161 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact305 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact303 fact304 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact306 : ¬(DiscreteTopology (sp1)) :=
  propLogic104 _ _ _ Shared00.fact152 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact307 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic92 _ _ _ fact303 fact306 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact308 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic80 _ _ _ Shared00.fact153 Shared03.fact70 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact309 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic104 _ _ _ Shared00.fact155 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact310 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic106 _ _ _ Shared00.fact154 Shared03.fact72 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact311 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic104 _ _ _ Shared00.fact159 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact312 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic113 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact313 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic66 _ _ fact312 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact314 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic104 _ _ _ Shared00.fact146 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact315 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic9 _ _ fact314 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact316 : ¬(T2Space (sp1)) :=
  propLogic104 _ _ _ Shared00.fact150 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact317 : ¬(CompactSpace (sp1)) :=
  propLogic113 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact318 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic104 _ _ _ Shared00.fact151 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact319 : ¬(Finite (sp1)) :=
  propLogic113 _ _ _ Shared03.fact58 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact320 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic96 _ _ _ Shared01.fact23 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact321 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact16 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact322 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact15 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact323 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact5 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact324 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic96 _ _ _ Shared01.fact25 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition325 : Nontrivial (CofiniteTopology ℕ) := by
  have h775 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h775
  have h774 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h775
    exact (inferInstance))
  exact h774
private theorem fact326 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h776 : Nontrivial (CofiniteTopology ℕ) := condition325
  have _h777 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic115 _ _ _ _ _ Shared01.fact14 Shared03.fact86 Shared01.fact7 Shared03.fact64 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact327 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h780 : Nontrivial (CofiniteTopology ℕ) := condition325
  have _h781 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact14 Shared03.fact86 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact328 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic9 _ _ fact327 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition329 : Nonempty (CofiniteTopology ℕ) := by
  have h788 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h788
  have h787 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h788
    exact (inferInstance))
  exact h787
private theorem fact330 : ¬(PreconnectedSpace (sp2)) :=
  have _h789 : Nonempty (CofiniteTopology ℕ) := condition329
  have _h790 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition269
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact331 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact26 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact332 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact330 fact331 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact333 : ¬(DiscreteTopology (sp2)) :=
  propLogic89 _ _ _ Shared01.fact4 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact334 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic92 _ _ _ fact330 fact333 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact335 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic19 _ _ _ Shared01.fact19 Shared03.fact70 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact336 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic95 _ _ _ Shared01.fact18 Shared03.fact76 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact337 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic100 _ _ _ Shared01.fact20 Shared03.fact72 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact338 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic95 _ _ _ Shared01.fact0 Shared03.fact75 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact339 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact79 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact340 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic66 _ _ fact339 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact341 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact13 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact342 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic9 _ _ fact341 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact343 : T1Space (sp2) :=
  propLogic95 _ _ _ Shared01.fact1 Shared03.fact82 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact344 : ¬(T2Space (sp2)) :=
  propLogic89 _ _ _ Shared01.fact21 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact345 : ¬(CompactSpace (sp2)) :=
  propLogic91 _ _ _ Shared03.fact63 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact346 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ Shared01.fact22 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact347 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ Shared01.fact17 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact348 : T0Space (sp2) :=
  propLogic95 _ _ _ Shared01.fact2 Shared03.fact80 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition349 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h829 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h829
private theorem fact350 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h830 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition349
  propLogic68 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact351 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic102 _ _ _ fact350 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact352 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h836 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition349
  propLogic67 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact353 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic2 _ _ fact352 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact354 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact353 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact355 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact352 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact356 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h844 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition349
  propLogic63 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact357 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact356 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact358 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h849 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition349
  propLogic69 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact359 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic102 _ _ _ fact358 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact360 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact107 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact361 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact128 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact362 : TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic14 _ _ _ fact360 fact361 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact363 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h860 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition349
  propLogic108 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h862 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h862
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition365 : Nonempty Unit := by
  have h864 : Nonempty Unit := inferInstance
  exact h864
private theorem fact366 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h863 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition364
  have _h865 : Nonempty Unit := condition365
  propLogic134 _ _ _ _ _ Shared03.fact199 fact362 Shared03.fact197 fact363 («conditional_rule.sum-nd-compact-open» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact367 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic174 _ _ _ Shared01.fact116 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact368 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h870 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition364
  have _h871 : Nonempty Unit := condition365
  propLogic107 _ _ _ fact367 Shared03.fact207 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact369 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic9 _ _ fact368 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact370 : ¬(PreconnectedSpace (sp6)) :=
  have _h877 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition364
  have _h878 : Nonempty Unit := condition365
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact371 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic6 _ _ Shared01.fact130 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact372 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic104 _ _ _ fact371 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact373 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact370 fact372 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact374 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
private theorem fact375 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic2 _ _ fact374 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact376 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ fact375 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact377 : ¬(DiscreteTopology (sp6)) :=
  propLogic104 _ _ _ fact376 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact378 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic92 _ _ _ fact370 fact377 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact379 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ Shared01.fact118 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact380 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic7 _ _ fact379 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact381 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic80 _ _ _ fact380 Shared03.fact205 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact382 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact379 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic105 _ _ _ fact382 Shared03.fact209 («conditional_rule.sum-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact384 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h904 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition364
  have _h905 : Nonempty Unit := condition365
  propLogic109 _ _ _ _ Shared03.fact199 Shared03.fact206 fact363 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact385 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact110 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact113 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact387 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact111 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact388 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic16 _ _ _ Shared01.fact115 Shared01.fact107 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact389 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic50 _ _ _ _ _ _ fact385 fact386 fact387 fact388 fact367 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact390 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic32 _ _ _ fact385 fact389 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact391 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic104 _ _ _ fact390 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact392 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic175 _ _ _ _ _ _ _ _ _ _ fact386 Shared03.fact212 fact363 Shared03.fact199 fact389 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact393 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic9 _ _ fact369 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact394 : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact126 («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : T1Space (sp6) :=
  propLogic105 _ _ _ fact394 Shared03.fact216 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact396 : T2Space (sp6) :=
  propLogic105 _ _ _ fact361 Shared03.fact215 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact397 : CompactSpace (sp6) :=
  propLogic105 _ _ _ fact360 Shared03.fact196 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact398 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact108 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact399 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic105 _ _ _ fact398 Shared03.fact208 («conditional_rule.sum-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact400 : T0Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ Shared01.fact127 («conditional_rule.countable-power-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact401 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ fact375 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact402 : ¬(Finite (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic30 _ _ _ fact400 fact401 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact403 : ¬(Finite (sp6)) :=
  propLogic104 _ _ _ fact402 («conditional_rule.sum-finite» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact404 : T0Space (sp6) :=
  propLogic105 _ _ _ fact400 Shared03.fact214 («conditional_rule.sum-t0» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared03.fact44, Shared03.fact36, Shared03.fact34, Shared03.fact24, Shared03.fact51, Shared03.fact28, Shared03.fact37, Shared03.fact26, fact0, Shared03.fact55, Shared03.fact38, Shared03.fact43, Shared03.fact39, Shared03.fact42, Shared03.fact33, Shared03.fact25, Shared03.fact50, Shared03.fact49, Shared03.fact27, Shared03.fact31, Shared03.fact41, Shared03.fact22, Shared03.fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared03.fact44) (dec_false Shared03.fact36) (dec_false Shared03.fact34) (dec_false Shared03.fact24) (dec_false Shared03.fact51) (dec_true Shared03.fact28) (dec_true Shared03.fact37) (dec_true Shared03.fact26) (dec_true fact0) (dec_false Shared03.fact55) (dec_true Shared03.fact38) (dec_true Shared03.fact43) (dec_false Shared03.fact39) (dec_true Shared03.fact42) (dec_true Shared03.fact33) (dec_true Shared03.fact25) (dec_true Shared03.fact50) (dec_true Shared03.fact49) (dec_false Shared03.fact27) (dec_false Shared03.fact31) (dec_true Shared03.fact41) (dec_true Shared03.fact22) (dec_false Shared03.fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact48, realises26⟩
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
theorem witness87 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact61, fact64, fact65, fact67, fact69, fact77, fact85, fact86, fact90, fact96, fact97, fact98, fact99, fact100, fact103, fact114, fact116, fact118, fact122, fact88, fact113, fact95, fact125⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (200704 : Nat).testBit i.val) :=
  Core.mk_realises 200704 (dec_false fact61) (dec_false fact64) (dec_false fact65) (dec_false fact67) (dec_false fact69) (dec_false fact77) (dec_false fact85) (dec_false fact86) (dec_false fact90) (dec_false fact96) (dec_false fact97) (dec_false fact98) (dec_true fact99) (dec_false fact100) (dec_false fact103) (dec_false fact114) (dec_true fact116) (dec_true fact118) (dec_false fact122) (dec_false fact88) (dec_false fact113) (dec_false fact95) (dec_false fact125)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact109, realises87⟩
-- 00000000001000000000000: sum(baire-space, countable-sum-sierpinski)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop)))) := ⟨fact126, fact127, fact128, fact129, fact130, fact131, fact138, fact143, fact147, fact149, fact151, fact155, fact157, fact159, fact161, fact164, fact142, fact166, fact167, fact144, fact169, fact148, fact170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → ℕ) ⊕ (ℕ × Prop)) = (fun i ↦ (1024 : Nat).testBit i.val) :=
  Core.mk_realises 1024 (dec_false fact126) (dec_false fact127) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_false fact131) (dec_false fact138) (dec_false fact143) (dec_false fact147) (dec_false fact149) (dec_true fact151) (dec_false fact155) (dec_false fact157) (dec_false fact159) (dec_false fact161) (dec_false fact164) (dec_false fact142) (dec_false fact166) (dec_false fact167) (dec_false fact144) (dec_false fact169) (dec_false fact148) (dec_false fact170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1024 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℕ × Prop)), inferInstance, fact140, realises92⟩
-- 00000000001000001100000: product(appert-space, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) := ⟨fact172, fact173, fact174, fact175, fact176, fact177, fact180, fact181, fact182, fact184, fact185, fact186, fact187, fact188, fact190, fact191, fact192, fact193, fact194, fact183, fact195, fact179, fact196⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)) = (fun i ↦ (197632 : Nat).testBit i.val) :=
  Core.mk_realises 197632 (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact184) (dec_true fact185) (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact183) (dec_false fact195) (dec_false fact179) (dec_false fact196)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)), inferInstance, fact197, realises94⟩
-- 00000000001000101100000: product(discrete-naturals-times-opc-discrete-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact199, fact200, fact201, fact202, fact203, fact204, fact207, fact208, fact209, fact211, fact212, fact213, fact214, fact215, fact217, fact218, fact219, fact220, fact221, fact210, fact222, fact206, fact223⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (214016 : Nat).testBit i.val) :=
  Core.mk_realises 214016 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact203) (dec_false fact204) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact217) (dec_false fact218) (dec_true fact219) (dec_true fact220) (dec_false fact221) (dec_false fact210) (dec_false fact222) (dec_false fact206) (dec_false fact223)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214016 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)), inferInstance, fact224, realises97⟩
-- 00000011101101101100000: product(baire-metric-c, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact226, fact227, fact228, fact229, fact230, fact231, fact233, fact237, fact240, fact241, fact243, fact245, fact246, fact249, fact251, fact257, fact258, fact259, fact260, fact261, fact256, fact262, fact263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (224704 : Nat).testBit i.val) :=
  Core.mk_realises 224704 (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact233) (dec_true fact237) (dec_true fact240) (dec_false fact241) (dec_true fact243) (dec_true fact245) (dec_false fact246) (dec_true fact249) (dec_true fact251) (dec_false fact257) (dec_true fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261) (dec_false fact256) (dec_false fact262) (dec_false fact263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224704 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact255, realises122⟩
-- 00000100000010101100100: sum(discrete-ordinal-limit-successors, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact264, fact265, fact266, fact267, fact268, fact270, fact271, fact272, fact275, fact277, fact278, fact279, fact280, fact281, fact283, fact284, fact285, fact286, fact287, fact273, fact288, fact276, fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  Core.mk_realises 1265696 (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact275) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_true fact283) (dec_false fact284) (dec_true fact285) (dec_true fact286) (dec_false fact287) (dec_false fact273) (dec_true fact288) (dec_false fact276) (dec_false fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact290, realises135⟩
-- 00000100001000100000000: sum(four-point-crown, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact291, fact292, fact293, fact294, fact295, fact297, fact298, fact301, fact305, fact307, fact308, fact309, fact310, fact311, fact313, fact315, fact300, fact316, fact317, fact303, fact318, fact306, fact319⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (17440 : Nat).testBit i.val) :=
  Core.mk_realises 17440 (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_true fact297) (dec_false fact298) (dec_false fact301) (dec_false fact305) (dec_false fact307) (dec_true fact308) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact313) (dec_false fact315) (dec_false fact300) (dec_false fact316) (dec_false fact317) (dec_false fact303) (dec_false fact318) (dec_false fact306) (dec_false fact319)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact299, realises139⟩
-- 00000100001101101000000: sum(cofinite-naturals, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact320, fact321, fact322, fact323, fact324, fact326, fact327, fact328, fact332, fact334, fact335, fact336, fact337, fact338, fact340, fact342, fact343, fact344, fact345, fact330, fact346, fact333, fact347⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (93216 : Nat).testBit i.val) :=
  Core.mk_realises 93216 (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact332) (dec_false fact334) (dec_true fact335) (dec_true fact336) (dec_false fact337) (dec_true fact338) (dec_true fact340) (dec_false fact342) (dec_true fact343) (dec_false fact344) (dec_false fact345) (dec_false fact330) (dec_false fact346) (dec_false fact333) (dec_false fact347)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact348, realises157⟩
-- 00000100001110001110100: sum(countable-power-pseudo-arc, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (T1Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (T2Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) := ⟨fact351, fact354, fact355, fact357, fact359, fact366, fact368, fact369, fact373, fact378, fact381, fact383, fact384, fact391, fact392, fact393, fact395, fact396, fact397, fact370, fact399, fact377, fact403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)) = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  Core.mk_realises 1514528 (dec_false fact351) (dec_false fact354) (dec_false fact355) (dec_false fact357) (dec_false fact359) (dec_true fact366) (dec_false fact368) (dec_false fact369) (dec_false fact373) (dec_false fact378) (dec_true fact381) (dec_true fact383) (dec_true fact384) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_true fact395) (dec_true fact396) (dec_true fact397) (dec_false fact370) (dec_true fact399) (dec_false fact377) (dec_false fact403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)), inferInstance, fact404, realises192⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
