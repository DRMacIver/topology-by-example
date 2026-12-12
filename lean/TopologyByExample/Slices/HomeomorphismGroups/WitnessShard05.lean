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
  propLogic1 _ _ Shared03.fact203 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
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
  propLogic137 _ _ _ Shared01.fact146 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h13 : Nonempty ℕ := condition1
  have _h14 : Nonempty (OnePoint ℕ) := condition2
  propLogic137 _ _ _ Shared01.fact136 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h17 : Nonempty ℕ := condition1
  have _h18 : Nonempty (OnePoint ℕ) := condition2
  propLogic137 _ _ _ Shared01.fact127 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h21 : Nonempty ℕ := condition1
  have _h22 : Nonempty (OnePoint ℕ) := condition2
  propLogic137 _ _ _ Shared01.fact153 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact9 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_openOrbitsSpace
private theorem fact10 : ¬(TopologyByExample.HomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic13 _ _ fact9 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ × OnePoint ℕ)))
private theorem fact11 : ¬(TopologyByExample.BihomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic13 _ _ fact10 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact12 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact11 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact13 : ¬(TopologyByExample.UniquelyHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  have _h31 : Nonempty ℕ := condition1
  have _h32 : Nonempty (OnePoint ℕ) := condition2
  propLogic159 _ _ _ _ _ Shared01.fact139 Shared01.fact157 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h35 : Nonempty ℕ := condition1
  have _h36 : Nonempty (OnePoint ℕ) := condition2
  propLogic137 _ _ _ Shared01.fact141 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact17 : Countable (OnePoint ℕ) :=
  propLogic33 _ _ Shared03.fact207 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact18 : Countable (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact207 fact17 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact19 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h44 : Nonempty ℕ := condition1
  propLogic16 _ _ Shared03.fact206 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic49 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic13 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact22 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact216 Shared03.fact217 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact23 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact215 Shared03.fact219 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h54 : Nonempty ℕ := condition1
  have _h55 : Nonempty (OnePoint ℕ) := condition2
  propLogic160 _ _ _ Shared03.fact205 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h58 : Nonempty ℕ := condition1
  have _h59 : Nonempty (OnePoint ℕ) := condition2
  propLogic160 _ _ _ Shared01.fact133 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact214 Shared03.fact209 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact27 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic7 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact28 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact212 Shared03.fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition29 : Nonempty TopologyByExample.Appert := by
  have h68 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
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
  have _h69 : Nonempty TopologyByExample.Appert := condition29
  have _h73 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact31 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact32 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  have _h76 : Nonempty TopologyByExample.Appert := condition29
  have _h77 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact24 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact33 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h80 : Nonempty TopologyByExample.Appert := condition29
  have _h81 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact23 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact34 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h84 : Nonempty TopologyByExample.Appert := condition29
  have _h85 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact35 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h88 : Nonempty TopologyByExample.Appert := condition29
  have _h89 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact33 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact36 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  have _h92 : Nonempty TopologyByExample.Appert := condition29
  propLogic161 _ _ _ _ Shared03.fact3 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact37 : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogic48 _ _ _ Shared03.fact210 Shared03.fact211 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact38 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact1 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact39 : ¬(DiscreteTopology (sp5)) :=
  have _h100 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic25 _ _ Shared03.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact40 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic8 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact41 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic13 _ _ fact40 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact42 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact43 : ¬(PreconnectedSpace (sp5)) :=
  have _h109 : Nonempty TopologyByExample.Appert := condition29
  have _h110 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact21 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact44 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic79 _ _ _ fact43 fact39 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact45 : TopologyByExample.FinitelyManyOrbitsSpace (sp5) :=
  propLogic29 _ _ _ Shared03.fact22 fact14 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact46 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic34 _ _ _ fact38 fact39 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact47 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h118 : Nonempty TopologyByExample.Appert := condition29
  have _h119 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact48 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic7 _ _ fact46 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact49 : Countable (sp5) :=
  propLogic29 _ _ _ Shared03.fact16 fact18 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact50 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp5)) :=
  propLogic49 _ _ _ fact49 fact39 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp5)) (h2 := h2))
private theorem fact51 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic13 _ _ fact41 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact52 : T1Space (sp5) :=
  propLogic29 _ _ _ Shared03.fact4 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact53 : T2Space (sp5) :=
  propLogic29 _ _ _ Shared03.fact3 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact54 : ¬(CompactSpace (sp5)) :=
  have _h134 : Nonempty TopologyByExample.Appert := condition29
  have _h135 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact55 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h138 : Nonempty TopologyByExample.Appert := condition29
  have _h139 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact28 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact56 : ¬(Finite (sp5)) :=
  have _h142 : Nonempty TopologyByExample.Appert := condition29
  have _h143 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact57 : T0Space (sp5) :=
  propLogic29 _ _ _ Shared03.fact32 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition58 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h148 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h148
private theorem fact59 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  have _h149 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h150 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact101 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact60 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  have _h153 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h154 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact99 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact61 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  have _h157 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h158 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact96 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact62 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  have _h161 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h162 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact84 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact63 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  have _h165 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h166 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic80 _ _ _ Shared03.fact104 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact64 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  have _h169 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  propLogic161 _ _ _ _ Shared03.fact80 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact65 : TopologyByExample.ScatteredSpace (sp3) :=
  propLogic29 _ _ _ Shared03.fact78 fact37 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact66 : ¬(DiscreteTopology (sp3)) :=
  have _h175 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic25 _ _ Shared03.fact98 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact67 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  propLogic8 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp3)))
private theorem fact68 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic13 _ _ fact67 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
private theorem fact69 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact68 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp3)))
private theorem fact70 : ¬(PreconnectedSpace (sp3)) :=
  have _h184 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h185 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact91 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact71 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic79 _ _ _ fact70 fact66 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact72 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp3)) :=
  have _h190 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h191 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact97 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact73 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  propLogic34 _ _ _ fact65 fact72 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp3)))
private theorem fact74 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic34 _ _ _ fact65 fact66 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp3)))
private theorem fact75 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp3)) :=
  have _h197 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h198 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic81 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact76 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic7 _ _ fact74 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp3)))
private theorem fact77 : ¬(TopologicalSpace.SeparableSpace (sp3)) :=
  have _h204 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic25 _ _ Shared03.fact102 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact78 : TopologyByExample.CountableDenseHomogeneousSpace (sp3) :=
  propLogic9 _ _ fact77 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp3)) (h1 := h1))
private theorem fact79 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic13 _ _ fact68 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp3)))
private theorem fact80 : T1Space (sp3) :=
  propLogic29 _ _ _ Shared03.fact81 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact81 : T2Space (sp3) :=
  propLogic29 _ _ _ Shared03.fact80 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact82 : ¬(CompactSpace (sp3)) :=
  have _h214 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h215 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic84 _ _ _ fact24 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact83 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  have _h218 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h219 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact100 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact84 : ¬(Finite (sp3)) :=
  have _h222 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition58
  have _h223 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic86 _ _ _ Shared03.fact83 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact85 : T0Space (sp3) :=
  propLogic29 _ _ _ Shared03.fact103 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition86 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h229 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h229
private theorem fact87 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h228 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h230 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact3 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact88 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h233 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h234 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact5 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact89 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h237 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h238 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact6 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact90 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h241 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h242 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact7 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact91 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h245 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h246 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact8 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact92 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h249 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic154 _ _ _ _ fact23 Shared02.fact95 fact4 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact93 : TopologyByExample.ScatteredSpace (sp4) :=
  propLogic38 _ _ _ fact37 Shared02.fact89 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact94 : ¬(DiscreteTopology (sp4)) :=
  have _h255 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic25 _ _ fact19 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact95 : ¬(TopologyByExample.HomogeneousSpace (sp4)) :=
  propLogic8 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp4)))
private theorem fact96 : ¬(TopologyByExample.BihomogeneousSpace (sp4)) :=
  propLogic13 _ _ fact95 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp4)))
private theorem fact97 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact96 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp4)))
private theorem fact98 : ¬(PreconnectedSpace (sp4)) :=
  have _h264 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h265 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic94 _ _ _ fact25 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact99 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  propLogic79 _ _ _ fact98 fact94 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp4)) (h2 := h2))
private theorem fact100 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic38 _ _ _ fact14 Shared02.fact91 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact101 : ¬(TopologyByExample.OpenOrbitsSpace (sp4)) :=
  propLogic34 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp4)))
private theorem fact102 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h273 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h274 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic92 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact103 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp4)) :=
  propLogic7 _ _ fact101 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp4)))
private theorem fact104 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h280 : Nonempty (ℕ × OnePoint ℕ) := condition30
  propLogic25 _ _ Shared02.fact93 («conditional_rule.product-separable-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact105 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic9 _ _ fact104 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact106 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic13 _ _ fact96 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp4)))
private theorem fact107 : T1Space (sp4) :=
  propLogic38 _ _ _ fact22 Shared02.fact96 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact108 : T2Space (sp4) :=
  propLogic38 _ _ _ fact23 Shared02.fact95 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact109 : ¬(CompactSpace (sp4)) :=
  have _h290 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h291 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic94 _ _ _ fact24 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact110 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h294 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h295 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic105 _ _ _ Shared02.fact92 («conditional_rule.product-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact111 : ¬(Finite (sp4)) :=
  have _h298 : Nonempty (ℕ × OnePoint ℕ) := condition30
  have _h299 : Nonempty TopologyByExample.FortTwoToC.Space := condition86
  propLogic94 _ _ _ fact27 («conditional_rule.product-finite» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact112 : T0Space (sp4) :=
  propLogic38 _ _ _ fact28 Shared02.fact94 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact113 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact82 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact114 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact75 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact115 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact73 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact116 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact61 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact117 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact74 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact118 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic92 _ _ _ Shared00.fact64 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact119 : ¬(LocallyConnectedSpace (ℕ → ℕ)) :=
  propLogic17 _ _ _ Shared01.fact133 («conditional_rule.countable-power-locally-connected» (X := (ℕ)))
private theorem fact120 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem fact121 : LocallyConnectedSpace Prop :=
  propLogic14 _ _ fact120 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem fact122 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic48 _ _ _ Shared01.fact142 fact121 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition123 : Nonempty (ℕ → ℕ) := by
  have h322 : Nonempty (ℕ → ℕ) := inferInstance
  exact h322
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition124 : Nonempty Prop := by
  have h326 : Nonempty Prop := inferInstance
  exact h326
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition125 : Nonempty (ℕ × Prop) := by
  have h325 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h325
  have h327 : Nonempty Prop := condition124
  let : Nonempty Prop := h327
  have h324 : Nonempty (ℕ × Prop) := inferInstance
  exact h324
private theorem fact126 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h323 : Nonempty (ℕ → ℕ) := condition123
  have _h328 : Nonempty (ℕ × Prop) := condition125
  propLogic93 _ _ _ fact119 fact122 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact127 : T0Space (ℕ × Prop) :=
  propLogic48 _ _ _ Shared03.fact212 Shared01.fact259 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact128 : T0Space ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic95 _ _ _ Shared00.fact57 fact127 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact129 : ¬(T1Space (ℕ × Prop)) :=
  have _h337 : Nonempty ℕ := condition1
  have _h338 : Nonempty Prop := condition124
  propLogic138 _ _ _ Shared01.fact260 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
private theorem fact130 : ¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact129 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact131 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic2 _ _ _ fact128 fact130 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact132 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h344 : Nonempty (ℕ → ℕ) := condition123
  have _h345 : Nonempty (ℕ × Prop) := condition125
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact133 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h349 : Nonempty ℕ := condition1
  have _h350 : Nonempty Prop := condition124
  propLogic138 _ _ _ Shared01.fact274 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
private theorem fact134 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact133 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact135 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic85 _ _ _ fact132 fact134 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact136 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared00.fact60 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact137 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic79 _ _ _ fact132 fact136 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact138 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × Prop) :=
  propLogic48 _ _ _ Shared01.fact140 Shared01.fact269 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (Prop)))
private theorem fact139 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic38 _ _ _ Shared00.fact76 fact138 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact140 : TopologyByExample.ScatteredSpace (ℕ × Prop) :=
  propLogic48 _ _ _ Shared03.fact210 Shared01.fact272 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact141 : ¬(DiscreteTopology (ℕ × Prop)) :=
  have _h367 : Nonempty ℕ := condition1
  propLogic16 _ _ Shared01.fact268 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (Prop)))
private theorem fact142 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × Prop)) :=
  propLogic34 _ _ _ fact140 fact141 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (ℕ × Prop)))
private theorem fact143 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact142 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact144 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × Prop)) :=
  have _h373 : Nonempty ℕ := condition1
  have _h374 : Nonempty Prop := condition124
  propLogic137 _ _ _ Shared01.fact141 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (Prop)))
private theorem fact145 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic106 _ _ _ Shared00.fact78 fact144 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact146 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic7 _ _ fact143 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact147 : SecondCountableTopology (ℕ × Prop) :=
  propLogic48 _ _ _ Shared01.fact148 Shared01.fact273 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (Prop)))
private theorem fact148 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic162 _ _ _ _ _ _ _ Shared00.fact85 fact147 fact140 fact141 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact149 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h386 : Nonempty ℕ := condition1
  have _h387 : Nonempty Prop := condition124
  propLogic138 _ _ _ Shared01.fact263 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
private theorem fact150 : ¬(CompletelyRegularSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact149 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact151 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic13 _ _ fact150 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact152 : ¬(T2Space (ℕ × Prop)) :=
  have _h393 : Nonempty ℕ := condition1
  have _h394 : Nonempty Prop := condition124
  propLogic138 _ _ _ Shared01.fact266 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
private theorem fact153 : ¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact152 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact154 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared00.fact63 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact155 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h401 : Nonempty ℕ := condition1
  have _h402 : Nonempty Prop := condition124
  propLogic138 _ _ _ Shared01.fact267 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
private theorem fact156 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic105 _ _ _ fact155 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact157 : ¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic94 _ _ _ Shared00.fact72 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact159 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact160 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact161 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition163 : Nontrivial (CofiniteTopology ℕ) := by
  have h419 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h419
  have h418 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h419
    exact (inferInstance))
  exact h418
private theorem fact164 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  have _h420 : Nontrivial (CofiniteTopology ℕ) := condition163
  have _h421 : Nonempty ℕ := condition1
  propLogic98 _ _ _ _ _ Shared01.fact112 Shared01.fact156 Shared01.fact105 Shared01.fact131 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact165 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h424 : Nontrivial (CofiniteTopology ℕ) := condition163
  have _h425 : Nonempty ℕ := condition1
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 Shared01.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact166 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ fact165 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp7)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty (CofiniteTopology ℕ) := by
  have h432 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h432
  have h431 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h432
    exact (inferInstance))
  exact h431
private theorem fact168 : ¬(PreconnectedSpace (sp7)) :=
  have _h433 : Nonempty (CofiniteTopology ℕ) := condition167
  have _h434 : Nonempty ℕ := condition1
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact169 : ¬(TotallySeparatedSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact170 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic85 _ _ _ fact168 fact169 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp7)) (h2 := h2))
private theorem fact171 : ¬(DiscreteTopology (sp7)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact172 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic79 _ _ _ fact168 fact171 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp7)) (h2 := h2))
private theorem fact173 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic29 _ _ _ Shared01.fact117 Shared01.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact174 : TopologyByExample.OpenOrbitsSpace (sp7) :=
  propLogic89 _ _ _ Shared01.fact116 Shared01.fact145 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact175 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp7)) :=
  propLogic88 _ _ _ Shared01.fact118 Shared01.fact141 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact176 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp7) :=
  propLogic29 _ _ _ Shared01.fact98 Shared01.fact144 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact177 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp7)) :=
  propLogic153 _ _ _ _ _ _ _ Shared01.fact107 Shared01.fact148 Shared01.fact106 Shared01.fact102 («conditional_rule.sum-countable-cdh-discrete» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact178 : ¬(CompletelyRegularSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact179 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic13 _ _ fact178 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact180 : T1Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact99 Shared03.fact216 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact181 : ¬(T2Space (sp7)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact182 : ¬(CompactSpace (sp7)) :=
  propLogic84 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact183 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact184 : ¬(Finite (sp7)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact185 : T0Space (sp7) :=
  propLogic89 _ _ _ Shared01.fact100 Shared03.fact212 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (ℕ)))
private theorem fact186 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic80 _ _ _ Shared01.fact121 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact187 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact114 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact188 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact113 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact189 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact103 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact190 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic80 _ _ _ Shared01.fact123 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition191 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h482 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h482
  have h483 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h482
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h483
  have h481 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h482
    let h_infinite := h483
    exact (inferInstance))
  exact h481
private theorem fact192 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h480 : Nontrivial (CofiniteTopology ℕ) := condition163
  have _h484 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic98 _ _ _ _ _ Shared01.fact112 Shared01.fact188 Shared01.fact105 Shared01.fact166 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact193 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h487 : Nontrivial (CofiniteTopology ℕ) := condition163
  have _h488 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared01.fact112 Shared01.fact188 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact194 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ fact193 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp1)))
private theorem fact195 : ¬(PreconnectedSpace (sp1)) :=
  have _h494 : Nonempty (CofiniteTopology ℕ) := condition167
  have _h495 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact196 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact124 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact197 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic85 _ _ _ fact195 fact196 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact198 : ¬(DiscreteTopology (sp1)) :=
  propLogic86 _ _ _ Shared01.fact102 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact199 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic79 _ _ _ fact195 fact198 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact200 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact117 Shared01.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact201 : TopologyByExample.OpenOrbitsSpace (sp1) :=
  propLogic89 _ _ _ Shared01.fact116 Shared01.fact178 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact202 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic88 _ _ _ Shared01.fact118 Shared01.fact174 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact203 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp1) :=
  propLogic29 _ _ _ Shared01.fact98 Shared01.fact177 (fun _ _ ↦ «conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact204 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact205 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic9 _ _ fact204 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact206 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact111 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact207 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic13 _ _ fact206 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact208 : T1Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact99 Shared01.fact184 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact209 : ¬(T2Space (sp1)) :=
  propLogic86 _ _ _ Shared01.fact119 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact210 : ¬(CompactSpace (sp1)) :=
  propLogic84 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact211 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic86 _ _ _ Shared01.fact120 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact212 : ¬(Finite (sp1)) :=
  propLogic86 _ _ _ Shared01.fact115 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact213 : T0Space (sp1) :=
  propLogic89 _ _ _ Shared01.fact100 Shared01.fact182 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact214 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic81 _ _ _ Shared01.fact146 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact215 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact216 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact136 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact217 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact127 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact218 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic81 _ _ _ Shared01.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition219 : Nontrivial TopologyByExample.FourPointCrown := by
  have h543 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h543
private theorem fact220 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h544 : Nontrivial TopologyByExample.FourPointCrown := condition219
  have _h545 : Nonempty ℕ := condition1
  propLogic98 _ _ _ _ _ Shared03.fact169 Shared01.fact156 Shared03.fact163 Shared01.fact131 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact221 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h548 : Nontrivial TopologyByExample.FourPointCrown := condition219
  have _h549 : Nonempty ℕ := condition1
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared01.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact222 : T0Space (sp6) :=
  propLogic89 _ _ _ Shared03.fact164 Shared03.fact212 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact223 : ¬(T1Space (sp6)) :=
  propLogic86 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact224 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ _ fact222 fact223 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition225 : Nonempty TopologyByExample.FourPointCrown := by
  have h559 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h559
private theorem fact226 : ¬(PreconnectedSpace (sp6)) :=
  have _h560 : Nonempty TopologyByExample.FourPointCrown := condition225
  have _h561 : Nonempty ℕ := condition1
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact227 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic86 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact228 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic85 _ _ _ fact226 fact227 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact229 : ¬(DiscreteTopology (sp6)) :=
  propLogic86 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact230 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic79 _ _ _ fact226 fact229 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact231 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic29 _ _ _ Shared03.fact175 Shared01.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact232 : ¬(TopologyByExample.OpenOrbitsSpace (sp6)) :=
  propLogic86 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact233 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp6)) :=
  propLogic88 _ _ _ Shared03.fact176 Shared01.fact141 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact234 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic7 _ _ fact232 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp6)))
private theorem fact235 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic133 _ _ _ _ _ _ _ Shared03.fact180 Shared01.fact148 Shared03.fact179 Shared03.fact174 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact236 : ¬(CompletelyRegularSpace (sp6)) :=
  propLogic86 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact237 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic13 _ _ fact236 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp6)))
private theorem fact238 : ¬(T2Space (sp6)) :=
  propLogic86 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact239 : ¬(CompactSpace (sp6)) :=
  propLogic84 _ _ _ Shared03.fact205 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact240 : ¬(TopologicalSpace.MetrizableSpace (sp6)) :=
  propLogic86 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact241 : ¬(Finite (sp6)) :=
  propLogic84 _ _ _ Shared03.fact204 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (ℕ)))
private theorem fact242 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic102 _ _ _ Shared01.fact179 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact243 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ _ Shared01.fact170 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact244 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ _ Shared01.fact169 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact245 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ _ Shared01.fact161 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact246 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic102 _ _ _ Shared01.fact185 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact247 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h603 : Nontrivial TopologyByExample.FourPointCrown := condition219
  have _h604 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic103 _ _ _ _ _ Shared03.fact169 Shared01.fact188 Shared03.fact163 Shared01.fact166 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact248 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h607 : Nontrivial TopologyByExample.FourPointCrown := condition219
  have _h608 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic104 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact169 Shared01.fact188 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact249 : T0Space (sp0) :=
  propLogic95 _ _ _ Shared03.fact164 Shared01.fact182 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact250 : ¬(T1Space (sp0)) :=
  propLogic94 _ _ _ Shared03.fact165 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact251 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ _ fact249 fact250 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp0)))
private theorem fact252 : ¬(PreconnectedSpace (sp0)) :=
  have _h618 : Nonempty TopologyByExample.FourPointCrown := condition225
  have _h619 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition191
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact253 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact182 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact254 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic85 _ _ _ fact252 fact253 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact255 : ¬(DiscreteTopology (sp0)) :=
  propLogic94 _ _ _ Shared03.fact174 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact256 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic79 _ _ _ fact252 fact255 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact257 : TopologyByExample.FinitelyManyOrbitsSpace (sp0) :=
  propLogic38 _ _ _ Shared03.fact175 Shared01.fact172 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact258 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact177 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact259 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp0)) :=
  propLogic106 _ _ _ Shared03.fact176 Shared01.fact174 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact260 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic7 _ _ fact258 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp0)))
private theorem fact261 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic105 _ _ _ Shared01.fact181 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact262 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic9 _ _ fact261 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact263 : ¬(CompletelyRegularSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact168 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact264 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic13 _ _ fact263 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp0)))
private theorem fact265 : ¬(T2Space (sp0)) :=
  propLogic94 _ _ _ Shared03.fact172 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact266 : ¬(CompactSpace (sp0)) :=
  propLogic105 _ _ _ Shared01.fact165 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact267 : ¬(TopologicalSpace.MetrizableSpace (sp0)) :=
  propLogic94 _ _ _ Shared03.fact173 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact268 : ¬(Finite (sp0)) :=
  propLogic105 _ _ _ Shared01.fact160 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition269 : Nontrivial TopologyByExample.SorgenfreyLine := by
  have h654 : Nontrivial TopologyByExample.SorgenfreyLine := inferInstance
  exact h654
private theorem fact270 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h655 : Nontrivial TopologyByExample.SorgenfreyLine := condition269
  propLogic18 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact271 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic81 _ _ _ fact270 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact272 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h661 : Nontrivial TopologyByExample.SorgenfreyLine := condition269
  propLogic10 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact273 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic7 _ _ fact272 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact274 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ fact273 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact275 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ fact272 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact276 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h669 : Nontrivial TopologyByExample.SorgenfreyLine := condition269
  propLogic0 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact277 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ fact276 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact278 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h674 : Nontrivial TopologyByExample.SorgenfreyLine := condition269
  propLogic20 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact279 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic81 _ _ _ fact278 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact280 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine := TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition281 : Nonempty TopologyByExample.SorgenfreyLine := by
  have h680 : Nonempty TopologyByExample.SorgenfreyLine := inferInstance
  exact h680
private theorem fact282 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SorgenfreyLine) :=
  have _h681 : Nonempty TopologyByExample.SorgenfreyLine := condition281
  propLogic6 _ _ _ _ _ Shared03.fact259 Shared03.fact262 Shared03.fact255 fact280 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact283 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic87 _ _ _ Shared03.fact259 fact282 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact284 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp2)) :=
  propLogic81 _ _ _ fact283 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact285 : TotallyDisconnectedSpace TopologyByExample.SorgenfreyLine :=
  propLogic14 _ _ Shared03.fact263 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact286 : TotallyDisconnectedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ fact285 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition287 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h690 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h690
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h692 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h692
private theorem fact289 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h691 : Nontrivial TopologyByExample.OpenRigidDendrite := condition287
  have _h693 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition288
  propLogic99 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact192 fact286 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact290 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic13 _ _ fact289 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition291 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h699 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h699
private theorem fact292 : ¬(PreconnectedSpace (sp2)) :=
  have _h700 : Nonempty TopologyByExample.OpenRigidDendrite := condition291
  have _h701 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition288
  propLogic83 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact293 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic86 _ _ _ Shared00.fact217 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact294 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic85 _ _ _ fact292 fact293 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact295 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
private theorem fact296 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SorgenfreyLine) :=
  propLogic13 _ _ fact295 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact297 : ¬(Subsingleton TopologyByExample.SorgenfreyLine) :=
  have _h712 : Nonempty TopologyByExample.SorgenfreyLine := condition281
  propLogic7 _ _ fact296 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact298 : ¬(DiscreteTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic11 _ _ fact297 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact299 : ¬(DiscreteTopology (sp2)) :=
  propLogic84 _ _ _ fact298 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact300 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic79 _ _ _ fact292 fact299 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact301 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp2)) :=
  have _h718 : Nontrivial TopologyByExample.OpenRigidDendrite := condition287
  have _h719 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition288
  propLogic108 _ _ _ _ Shared00.fact192 fact286 Shared00.fact208 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact302 : ¬(TopologyByExample.OpenOrbitsSpace (sp2)) :=
  propLogic86 _ _ _ Shared00.fact212 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact303 : TopologyByExample.HomeomorphismFixedPointProperty (sp2) :=
  have _h724 : Nontrivial TopologyByExample.OpenRigidDendrite := condition287
  have _h725 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition288
  propLogic100 _ _ _ _ Shared00.fact192 fact286 Shared00.fact210 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact304 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp2)) :=
  propLogic7 _ _ fact302 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp2)))
private theorem fact305 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic4 _ _ Shared03.fact256 («conditional_rule.countable-power-separable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact306 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp2)) :=
  have _h732 : Nontrivial TopologyByExample.OpenRigidDendrite := condition287
  have _h733 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition288
  propLogic121 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact198 fact305 Shared00.fact192 fact286 Shared00.fact202 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact307 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogic14 _ _ Shared00.fact197 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact308 : FirstCountableTopology (sp2) :=
  propLogic89 _ _ _ fact307 Shared02.fact38 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact309 : T0Space (sp2) :=
  propLogic89 _ _ _ Shared00.fact213 Shared02.fact46 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact310 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic84 _ _ _ Shared02.fact42 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact311 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic156 _ _ _ _ fact308 fact309 fact310 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp2)))
private theorem fact312 : T1Space (sp2) :=
  propLogic89 _ _ _ Shared00.fact194 Shared02.fact47 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact313 : T2Space (sp2) :=
  propLogic89 _ _ _ Shared00.fact193 Shared02.fact48 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact314 : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
private theorem fact315 : ¬(CompactSpace TopologyByExample.SorgenfreyLine) :=
  propLogic13 _ _ fact314 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact316 : ¬(CompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic3 _ _ fact315 («conditional_rule.countable-power-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact317 : ¬(CompactSpace (sp2)) :=
  propLogic84 _ _ _ fact316 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact318 : ¬(SecondCountableTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic3 _ _ Shared03.fact257 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact319 : ¬(Finite (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic13 _ _ fact318 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact320 : ¬(Finite (sp2)) :=
  propLogic84 _ _ _ fact319 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared01.fact146, Shared01.fact138, Shared01.fact136, Shared01.fact127, Shared01.fact153, Shared01.fact131, Shared01.fact139, Shared01.fact129, fact0, Shared01.fact157, Shared01.fact140, Shared01.fact145, Shared01.fact141, Shared01.fact144, Shared01.fact135, Shared01.fact128, Shared03.fact216, Shared03.fact215, Shared03.fact205, Shared01.fact133, Shared03.fact214, Shared03.fact203, Shared03.fact204⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared01.fact146) (dec_false Shared01.fact138) (dec_false Shared01.fact136) (dec_false Shared01.fact127) (dec_false Shared01.fact153) (dec_true Shared01.fact131) (dec_true Shared01.fact139) (dec_true Shared01.fact129) (dec_true fact0) (dec_false Shared01.fact157) (dec_true Shared01.fact140) (dec_true Shared01.fact145) (dec_false Shared01.fact141) (dec_true Shared01.fact144) (dec_true Shared01.fact135) (dec_true Shared01.fact128) (dec_true Shared03.fact216) (dec_true Shared03.fact215) (dec_false Shared03.fact205) (dec_false Shared01.fact133) (dec_true Shared03.fact214) (dec_true Shared03.fact203) (dec_false Shared03.fact204)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact212, realises26⟩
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
-- 00000000001000001100000: product(appert-space, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness105 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) := ⟨fact31, fact32, fact33, fact34, fact35, fact36, fact40, fact41, fact42, fact44, fact45, fact46, fact47, fact48, fact50, fact51, fact52, fact53, fact54, fact43, fact55, fact39, fact56⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises105 : Core.studyRow ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)) = (fun i ↦ (197632 : Nat).testBit i.val) :=
  Core.mk_realises 197632 (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact40) (dec_false fact41) (dec_false fact42) (dec_false fact44) (dec_true fact45) (dec_false fact46) (dec_false fact47) (dec_false fact48) (dec_false fact50) (dec_false fact51) (dec_true fact52) (dec_true fact53) (dec_false fact54) (dec_false fact43) (dec_false fact55) (dec_false fact39) (dec_false fact56)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow105 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)), inferInstance, fact57, realises105⟩
-- 00000000000000101100000: product(closed-ordinal-c-plus, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness108 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) := ⟨fact59, fact60, fact61, fact62, fact63, fact64, fact67, fact68, fact69, fact71, fact73, fact74, fact75, fact76, fact78, fact79, fact80, fact81, fact82, fact70, fact83, fact66, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises108 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (212992 : Nat).testBit i.val) :=
  Core.mk_realises 212992 (dec_false fact59) (dec_false fact60) (dec_false fact61) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact71) (dec_false fact73) (dec_false fact74) (dec_false fact75) (dec_false fact76) (dec_true fact78) (dec_false fact79) (dec_true fact80) (dec_true fact81) (dec_false fact82) (dec_false fact70) (dec_false fact83) (dec_false fact66) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow108 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)), inferInstance, fact85, realises108⟩
-- 00000000001000101100000: product(discrete-naturals-times-opc-discrete-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness111 : (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact87, fact88, fact89, fact90, fact91, fact92, fact95, fact96, fact97, fact99, fact100, fact101, fact102, fact103, fact105, fact106, fact107, fact108, fact109, fact98, fact110, fact94, fact111⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises111 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (214016 : Nat).testBit i.val) :=
  Core.mk_realises 214016 (dec_false fact87) (dec_false fact88) (dec_false fact89) (dec_false fact90) (dec_false fact91) (dec_false fact92) (dec_false fact95) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_true fact100) (dec_false fact101) (dec_false fact102) (dec_false fact103) (dec_true fact105) (dec_false fact106) (dec_true fact107) (dec_true fact108) (dec_false fact109) (dec_false fact98) (dec_false fact110) (dec_false fact94) (dec_false fact111)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214016 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)), inferInstance, fact112, realises111⟩
-- 00000000001000000000000: sum(baire-space, countable-sum-sierpinski)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness121 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop)))) := ⟨fact113, fact114, fact115, fact116, fact117, fact118, fact126, fact131, fact135, fact137, fact139, fact143, fact145, fact146, fact148, fact151, fact130, fact153, fact154, fact132, fact156, fact136, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises121 : Core.studyRow ((ℕ → ℕ) ⊕ (ℕ × Prop)) = (fun i ↦ (1024 : Nat).testBit i.val) :=
  Core.mk_realises 1024 (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact126) (dec_false fact131) (dec_false fact135) (dec_false fact137) (dec_true fact139) (dec_false fact143) (dec_false fact145) (dec_false fact146) (dec_false fact148) (dec_false fact151) (dec_false fact130) (dec_false fact153) (dec_false fact154) (dec_false fact132) (dec_false fact156) (dec_false fact136) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow121 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1024 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℕ × Prop)), inferInstance, fact128, realises121⟩
-- 00000100001101001000000: sum(cofinite-naturals, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (ℕ))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (ℕ)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (ℕ)))) := ⟨fact158, fact159, fact160, fact161, fact162, fact164, fact165, fact166, fact170, fact172, fact173, fact174, fact175, fact176, fact177, fact179, fact180, fact181, fact182, fact168, fact183, fact171, fact184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (ℕ)) = (fun i ↦ (76832 : Nat).testBit i.val) :=
  Core.mk_realises 76832 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact170) (dec_false fact172) (dec_true fact173) (dec_true fact174) (dec_false fact175) (dec_true fact176) (dec_false fact177) (dec_false fact179) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact168) (dec_false fact183) (dec_false fact171) (dec_false fact184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (76832 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (ℕ)), inferInstance, fact185, realises139⟩
-- 00000100001101101000000: sum(cofinite-naturals, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness140 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact186, fact187, fact188, fact189, fact190, fact192, fact193, fact194, fact197, fact199, fact200, fact201, fact202, fact203, fact205, fact207, fact208, fact209, fact210, fact195, fact211, fact198, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises140 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (93216 : Nat).testBit i.val) :=
  Core.mk_realises 93216 (dec_false fact186) (dec_false fact187) (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact197) (dec_false fact199) (dec_true fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_true fact205) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210) (dec_false fact195) (dec_false fact211) (dec_false fact198) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow140 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact213, realises140⟩
-- 00000100001000000000000: sum(four-point-crown, discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness164 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (ℕ)))) := ⟨fact214, fact215, fact216, fact217, fact218, fact220, fact221, fact224, fact228, fact230, fact231, fact232, fact233, fact234, fact235, fact237, fact223, fact238, fact239, fact226, fact240, fact229, fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises164 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (ℕ)) = (fun i ↦ (1056 : Nat).testBit i.val) :=
  Core.mk_realises 1056 (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_true fact220) (dec_false fact221) (dec_false fact224) (dec_false fact228) (dec_false fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact237) (dec_false fact223) (dec_false fact238) (dec_false fact239) (dec_false fact226) (dec_false fact240) (dec_false fact229) (dec_false fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow164 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1056 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (ℕ)), inferInstance, fact222, realises164⟩
-- 00000100001000100000000: sum(four-point-crown, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness165 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact251, fact254, fact256, fact257, fact258, fact259, fact260, fact262, fact264, fact250, fact265, fact266, fact252, fact267, fact255, fact268⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises165 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (17440 : Nat).testBit i.val) :=
  Core.mk_realises 17440 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_false fact251) (dec_false fact254) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_true fact262) (dec_false fact264) (dec_false fact250) (dec_false fact265) (dec_false fact266) (dec_false fact252) (dec_false fact267) (dec_false fact255) (dec_false fact268)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow165 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact249, realises165⟩
-- 00000000000010001100000: sum(open-rigid-dendrite, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness178 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact271, fact274, fact275, fact277, fact279, fact284, fact289, fact290, fact294, fact300, fact301, fact302, fact303, fact304, fact306, fact311, fact312, fact313, fact317, fact292, fact310, fact299, fact320⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises178 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (200704 : Nat).testBit i.val) :=
  Core.mk_realises 200704 (dec_false fact271) (dec_false fact274) (dec_false fact275) (dec_false fact277) (dec_false fact279) (dec_false fact284) (dec_false fact289) (dec_false fact290) (dec_false fact294) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_false fact306) (dec_false fact311) (dec_true fact312) (dec_true fact313) (dec_false fact317) (dec_false fact292) (dec_false fact310) (dec_false fact299) (dec_false fact320)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow178 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact309, realises178⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
