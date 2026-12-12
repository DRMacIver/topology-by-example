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
public import TopologyByExample.Operators.OpenExtension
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
public import TopologyByExample.Spaces.DiscreteReals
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
public import TopologyByExample.Spaces.ThomasPlank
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
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)
private noncomputable abbrev sp8 := (ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)
private noncomputable abbrev sp9 := (TopologyByExample.Appert) × (ℕ × OnePoint ℕ)
private theorem fact0 : TopologyByExample.StronglyTwoHomogeneousSpace ℕ :=
  propLogic0 _ _ Shared03.fact273 (fun _ ↦ «conditional_rule.discrete-implies-strongly-2-homogeneous» (X := (ℕ)))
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
  propLogic146 _ _ _ Shared03.fact292 («conditional_rule.product-rigid-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact4 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ × OnePoint ℕ)) := TopologyByExample.OpenProblemSpaceProperties.nat_prod_onePointNat_not_compactOpenHomeoGroup
private theorem fact5 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.finite-homeomorphism-group-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact6 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h13 : Nonempty ℕ := condition1
  have _h14 : Nonempty (OnePoint ℕ) := condition2
  propLogic146 _ _ _ Shared03.fact286 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact7 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h17 : Nonempty ℕ := condition1
  have _h18 : Nonempty (OnePoint ℕ) := condition2
  propLogic146 _ _ _ Shared03.fact275 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact8 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ × OnePoint ℕ)) :=
  have _h21 : Nonempty ℕ := condition1
  have _h22 : Nonempty (OnePoint ℕ) := condition2
  propLogic146 _ _ _ Shared03.fact295 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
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
  propLogic165 _ _ _ _ _ Shared02.fact137 Shared02.fact155 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact14 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × OnePoint ℕ) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.finitelyManyOrbitsSpace
private theorem fact15 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × OnePoint ℕ)) :=
  have _h35 : Nonempty ℕ := condition1
  have _h36 : Nonempty (OnePoint ℕ) := condition2
  propLogic146 _ _ _ Shared02.fact139 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact16 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × OnePoint ℕ)) := TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_stronglyLocallyHomogeneousSpace
private theorem fact17 : Countable (OnePoint ℕ) :=
  propLogic26 _ _ Shared02.fact132 («conditional_rule.one-point-compactification-countable» (X := (ℕ)))
private theorem fact18 : Countable (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared02.fact132 fact17 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact19 : ¬(DiscreteTopology (ℕ × OnePoint ℕ)) :=
  have _h44 : Nonempty ℕ := condition1
  propLogic24 _ _ Shared00.fact213 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact20 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ × OnePoint ℕ)) :=
  propLogic30 _ _ _ fact18 fact19 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (ℕ × OnePoint ℕ)) (h2 := h2))
private theorem fact21 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (ℕ × OnePoint ℕ)) :=
  propLogic2 _ _ fact11 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (ℕ × OnePoint ℕ)))
private theorem fact22 : T1Space (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared02.fact150 Shared00.fact224 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact23 : T2Space (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared02.fact149 Shared00.fact226 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact24 : ¬(CompactSpace (ℕ × OnePoint ℕ)) :=
  have _h54 : Nonempty ℕ := condition1
  have _h55 : Nonempty (OnePoint ℕ) := condition2
  propLogic166 _ _ _ Shared02.fact127 («conditional_rule.product-compact» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact25 : ¬(PreconnectedSpace (ℕ × OnePoint ℕ)) :=
  have _h58 : Nonempty ℕ := condition1
  have _h59 : Nonempty (OnePoint ℕ) := condition2
  propLogic166 _ _ _ Shared02.fact131 («conditional_rule.product-connected» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact26 : TopologicalSpace.MetrizableSpace (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared02.fact141 Shared00.fact216 (fun _ _ ↦ «conditional_rule.product-metrizable.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact27 : ¬(Finite (ℕ × OnePoint ℕ)) :=
  propLogic4 _ _ fact4 (fun _ ↦ «conditional_rule.finite-implies-compact-open-homeo-group» (X := (ℕ × OnePoint ℕ)))
private theorem fact28 : T0Space (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared03.fact279 Shared00.fact220 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact29 : ¬(TopologyByExample.AbelianHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ Shared02.fact5 Shared02.fact6 (fun _ _ ↦ «conditional_rule.discrete-abelian-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact30 : ¬(TopologyByExample.RigidSpace (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact29 (fun _ ↦ «conditional_rule.rigid-implies-abelian-homeomorphism-group» (X := (WithDiscreteTopology ℝ)))
private theorem fact31 : ¬(TopologyByExample.RigidSpace (sp7)) :=
  propLogic43 _ _ fact30 («conditional_rule.open-extension-rigid» (X := (WithDiscreteTopology ℝ)))
private theorem fact32 : ¬(TopologyByExample.CountableHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic13 _ _ _ Shared02.fact5 Shared02.fact6 (fun _ _ ↦ «conditional_rule.discrete-countable-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact33 : ¬(TopologyByExample.FiniteHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic4 _ _ fact32 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact34 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact33 («conditional_rule.open-extension-finite-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact35 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact32 («conditional_rule.open-extension-countable-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact36 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact29 («conditional_rule.open-extension-abelian-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact37 : ¬(TopologyByExample.TorsionHomeomorphismGroup (WithDiscreteTopology ℝ)) :=
  propLogic22 _ _ _ Shared02.fact5 Shared02.fact6 (fun _ _ ↦ «conditional_rule.discrete-torsion-homeo-implies-finite» (X := (WithDiscreteTopology ℝ)))
private theorem fact38 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp7)) :=
  propLogic43 _ _ fact37 («conditional_rule.open-extension-torsion-homeo» (X := (WithDiscreteTopology ℝ)))
private theorem fact39 : TopologyByExample.CompactOpenHomeoGroup (sp7) :=
  propLogic167 _ _ Shared02.fact5 («conditional_rule.open-extension-discrete-compact-open-homeo-group» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition40 : Nonempty (WithDiscreteTopology ℝ) := by
  have h91 : Uncountable (WithDiscreteTopology ℝ) := ⟨TopologyByExample.DiscreteReals.not_countable⟩
  let : Uncountable (WithDiscreteTopology ℝ) := h91
  have h92 : Infinite (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h91
    exact (inferInstance))
  let : Infinite (WithDiscreteTopology ℝ) := h92
  have h90 : Nonempty (WithDiscreteTopology ℝ) := (by
    let X := WithDiscreteTopology ℝ
    let h_uncountable := h91
    let h_infinite := h92
    exact (inferInstance))
  exact h90
private theorem fact41 : ¬(TopologyByExample.HomogeneousSpace (sp7)) :=
  have _h93 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic154 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact42 : T0Space (sp7) :=
  propLogic26 _ _ Shared02.fact43 («conditional_rule.open-extension-t0» (X := (WithDiscreteTopology ℝ)))
private theorem fact43 : ¬(T1Space (sp7)) :=
  have _h99 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic88 _ («conditional_rule.open-extension-not-t1» (X := (WithDiscreteTopology ℝ)))
private theorem fact44 : ¬(TopologyByExample.BihomogeneousSpace (sp7)) :=
  propLogic13 _ _ _ fact42 fact43 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp7)))
private theorem fact45 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact44 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp7)))
private theorem fact46 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact41 (fun _ ↦ «conditional_rule.uniquely-homogeneous-implies-homogeneous» (X := (sp7)))
private theorem fact47 : TopologyByExample.FinitelyManyOrbitsSpace (sp7) :=
  propLogic26 _ _ Shared00.fact167 («conditional_rule.open-extension-finitely-many-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact48 : ¬(TopologyByExample.OpenOrbitsSpace (sp7)) :=
  have _h109 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic155 _ _ («conditional_rule.open-extension-not-open-orbits» (X := (WithDiscreteTopology ℝ)))
private theorem fact49 : TopologyByExample.HomeomorphismFixedPointProperty (sp7) :=
  propLogic42 _ («conditional_rule.open-extension-hfpp» (X := (WithDiscreteTopology ℝ)))
private theorem fact50 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp7)) :=
  propLogic4 _ _ fact48 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp7)))
private theorem fact51 : ¬(TopologicalSpace.SeparableSpace (sp7)) :=
  propLogic43 _ _ Shared02.fact24 («conditional_rule.open-extension-separable» (X := (WithDiscreteTopology ℝ)))
private theorem fact52 : TopologyByExample.CountableDenseHomogeneousSpace (sp7) :=
  propLogic53 _ _ fact51 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp7)) (h1 := h1))
private theorem fact53 : ¬(CompletelyRegularSpace (sp7)) :=
  have _h121 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic88 _ («conditional_rule.open-extension-not-completely-regular» (X := (WithDiscreteTopology ℝ)))
private theorem fact54 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp7)) :=
  propLogic2 _ _ fact53 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp7)))
private theorem fact55 : ¬(T2Space (sp7)) :=
  have _h125 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic88 _ («conditional_rule.open-extension-not-t2» (X := (WithDiscreteTopology ℝ)))
private theorem fact56 : CompactSpace (sp7) :=
  propLogic42 _ («conditional_rule.open-extension-compact» (X := (WithDiscreteTopology ℝ)))
private theorem fact57 : PreconnectedSpace (sp7) :=
  propLogic42 _ («conditional_rule.open-extension-connected» (X := (WithDiscreteTopology ℝ)))
private theorem fact58 : ¬(TopologicalSpace.MetrizableSpace (sp7)) :=
  have _h132 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic88 _ («conditional_rule.open-extension-not-metrizable» (X := (WithDiscreteTopology ℝ)))
private theorem fact59 : ¬(DiscreteTopology (sp7)) :=
  have _h135 : Nonempty (WithDiscreteTopology ℝ) := condition40
  propLogic88 _ («conditional_rule.open-extension-not-discrete» (X := (WithDiscreteTopology ℝ)))
private theorem fact60 : ¬(Finite (sp7)) :=
  propLogic43 _ _ Shared02.fact6 («conditional_rule.open-extension-finite» (X := (WithDiscreteTopology ℝ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition61 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := by
  have h140 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := TopologyByExample.ClosedOrdinalCPlus.nonempty
  exact h140
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition62 : Nonempty (ℕ × OnePoint ℕ) := by
  have h143 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h143
  have h144 : Nonempty (OnePoint ℕ) := condition2
  let : Nonempty (OnePoint ℕ) := h144
  have h142 : Nonempty (ℕ × OnePoint ℕ) := inferInstance
  exact h142
private theorem fact63 : ¬(TopologyByExample.RigidSpace (sp5)) :=
  have _h141 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h145 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared01.fact69 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact64 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp5)) :=
  have _h148 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h149 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared01.fact67 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact65 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp5)) :=
  have _h152 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h153 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared01.fact64 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact66 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp5)) :=
  have _h156 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h157 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared01.fact52 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact67 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp5)) :=
  have _h160 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h161 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared01.fact72 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact68 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp5)) :=
  have _h164 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  propLogic168 _ _ _ _ Shared01.fact48 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact69 : TopologyByExample.ScatteredSpace (ℕ × OnePoint ℕ) :=
  propLogic19 _ _ _ Shared03.fact278 Shared00.fact218 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (OnePoint ℕ)))
private theorem fact70 : TopologyByExample.ScatteredSpace (sp5) :=
  propLogic14 _ _ _ Shared01.fact46 fact69 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact71 : ¬(DiscreteTopology (sp5)) :=
  have _h172 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic41 _ _ Shared01.fact66 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact72 : ¬(TopologyByExample.HomogeneousSpace (sp5)) :=
  propLogic17 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp5)))
private theorem fact73 : ¬(TopologyByExample.BihomogeneousSpace (sp5)) :=
  propLogic2 _ _ fact72 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp5)))
private theorem fact74 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact73 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp5)))
private theorem fact75 : ¬(PreconnectedSpace (sp5)) :=
  have _h181 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h182 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared01.fact59 («conditional_rule.product-connected» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact76 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp5)) :=
  propLogic91 _ _ _ fact75 fact71 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp5)) (h2 := h2))
private theorem fact77 : ¬(TopologyByExample.FiniteCantorBendixsonRankSpace (sp5)) :=
  have _h187 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h188 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared01.fact65 («conditional_rule.product-finite-cantor-bendixson-rank» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact78 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp5)) :=
  propLogic10 _ _ _ fact70 fact77 (fun _ _ ↦ «conditional_rule.scattered-finitely-many-orbits-implies-finite-cantor-bendixson-rank» (X := (sp5)))
private theorem fact79 : ¬(TopologyByExample.OpenOrbitsSpace (sp5)) :=
  propLogic10 _ _ _ fact70 fact71 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp5)))
private theorem fact80 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp5)) :=
  have _h194 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h195 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic81 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact81 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp5)) :=
  propLogic4 _ _ fact79 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp5)))
private theorem fact82 : ¬(TopologicalSpace.SeparableSpace (sp5)) :=
  have _h201 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic41 _ _ Shared01.fact70 («conditional_rule.product-separable-first-factor» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact83 : TopologyByExample.CountableDenseHomogeneousSpace (sp5) :=
  propLogic53 _ _ fact82 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp5)) (h1 := h1))
private theorem fact84 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp5)) :=
  propLogic2 _ _ fact73 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp5)))
private theorem fact85 : T1Space (sp5) :=
  propLogic14 _ _ _ Shared01.fact49 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact86 : T2Space (sp5) :=
  propLogic14 _ _ _ Shared01.fact48 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact87 : ¬(CompactSpace (sp5)) :=
  have _h211 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h212 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic83 _ _ _ fact24 («conditional_rule.product-compact» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact88 : ¬(TopologicalSpace.MetrizableSpace (sp5)) :=
  have _h215 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h216 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared01.fact68 («conditional_rule.product-metrizable» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact89 : ¬(Finite (sp5)) :=
  have _h219 : Nonempty TopologyByExample.ClosedOrdinalCPlus.Space := condition61
  have _h220 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared01.fact51 («conditional_rule.product-finite» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact90 : T0Space (sp5) :=
  propLogic14 _ _ _ Shared01.fact71 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.ClosedOrdinalCPlus.Space)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition91 : Nontrivial TopologyByExample.SorgenfreyLine := by
  have h226 : Nontrivial TopologyByExample.SorgenfreyLine := inferInstance
  exact h226
private theorem fact92 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h227 : Nontrivial TopologyByExample.SorgenfreyLine := condition91
  propLogic55 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact93 : ¬(TopologyByExample.RigidSpace (sp3)) :=
  propLogic81 _ _ _ fact92 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact94 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h233 : Nontrivial TopologyByExample.SorgenfreyLine := condition91
  propLogic54 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact95 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic4 _ _ fact94 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact96 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact95 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact97 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact94 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact98 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h241 : Nontrivial TopologyByExample.SorgenfreyLine := condition91
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact99 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact98 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact100 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  have _h246 : Nontrivial TopologyByExample.SorgenfreyLine := condition91
  propLogic56 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact101 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp3)) :=
  propLogic81 _ _ _ fact100 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact102 : T2Space TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instT2Space
private theorem fact103 : ZeroDimensionalSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instZeroDimensionalSpace
private theorem fact104 : TopologyByExample.HomogeneousSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.homogeneousSpace
private theorem fact105 : TopologyByExample.NowhereLocallyCompactSpace TopologyByExample.SorgenfreyLine := TopologyByExample.sorgenfreyLine_nowhereLocallyCompact
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition106 : Nonempty TopologyByExample.SorgenfreyLine := by
  have h252 : Nonempty TopologyByExample.SorgenfreyLine := inferInstance
  exact h252
private theorem fact107 : ¬(TopologyByExample.CompactOpenHomeoGroup TopologyByExample.SorgenfreyLine) :=
  have _h253 : Nonempty TopologyByExample.SorgenfreyLine := condition106
  propLogic52 _ _ _ _ _ fact102 fact103 fact104 fact105 (fun _ _ _ _ ↦ «conditional_rule.homogeneous-zero-dimensional-nowhere-locally-compact-t2-implies-not-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact108 : ¬(TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic96 _ _ _ fact102 fact107 («conditional_rule.countable-power-compact-open-homeo-group» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact109 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp3)) :=
  propLogic81 _ _ _ fact108 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact110 : T1Space TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ fact102 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact111 : T0Space TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ fact110 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact112 : TotallySeparatedSpace TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ _ fact103 fact111 (fun _ _ ↦ «conditional_rule.zero-dimensional-t0-implies-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact113 : TotallyDisconnectedSpace TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ fact112 (fun _ ↦ «conditional_rule.totally-separated-implies-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact114 : TotallyDisconnectedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact113 («conditional_rule.countable-power-totally-disconnected» (X := (TopologyByExample.SorgenfreyLine)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition115 : Nontrivial TopologyByExample.OpenRigidDendrite := by
  have h268 : Nontrivial TopologyByExample.OpenRigidDendrite := TopologyByExample.OpenRigidDendrite.nontrivial
  exact h268
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition116 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := by
  have h270 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := inferInstance
  exact h270
private theorem fact117 : ¬(TopologyByExample.HomogeneousSpace (sp3)) :=
  have _h269 : Nontrivial TopologyByExample.OpenRigidDendrite := condition115
  have _h271 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact183 fact114 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact118 : ¬(TopologyByExample.BihomogeneousSpace (sp3)) :=
  propLogic2 _ _ fact117 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp3)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition119 : Nonempty TopologyByExample.OpenRigidDendrite := by
  have h277 : Nonempty TopologyByExample.OpenRigidDendrite := (let _ := TopologyByExample.OpenRigidDendrite.nontrivial; inferInstance)
  exact h277
private theorem fact120 : ¬(PreconnectedSpace (sp3)) :=
  have _h278 : Nonempty TopologyByExample.OpenRigidDendrite := condition119
  have _h279 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact121 : ¬(TotallySeparatedSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact208 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact122 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp3)) :=
  propLogic90 _ _ _ fact120 fact121 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp3)) (h2 := h2))
private theorem fact123 : ¬(TopologyByExample.HomeomorphismFixedPointProperty TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_homeomorphismFixedPointProperty
private theorem fact124 : ¬(TopologyByExample.FixedPointProperty TopologyByExample.SorgenfreyLine) :=
  propLogic2 _ _ fact123 (fun _ ↦ «conditional_rule.fixed-point-property-implies-hfpp» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact125 : ¬(Subsingleton TopologyByExample.SorgenfreyLine) :=
  have _h290 : Nonempty TopologyByExample.SorgenfreyLine := condition106
  propLogic4 _ _ fact124 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-fixed-point-property» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact126 : ¬(DiscreteTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic34 _ _ fact125 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact127 : ¬(DiscreteTopology (sp3)) :=
  propLogic83 _ _ _ fact126 («conditional_rule.sum-discrete» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact128 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp3)) :=
  propLogic91 _ _ _ fact120 fact127 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp3)) (h2 := h2))
private theorem fact129 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp3)) :=
  have _h296 : Nontrivial TopologyByExample.OpenRigidDendrite := condition115
  have _h297 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic84 _ _ _ _ Shared03.fact183 fact114 Shared03.fact198 («conditional_rule.sum-ctd-finitely-many-orbits-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact130 : ¬(TopologyByExample.OpenOrbitsSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact202 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact131 : TopologyByExample.HomeomorphismFixedPointProperty (sp3) :=
  have _h302 : Nontrivial TopologyByExample.OpenRigidDendrite := condition115
  have _h303 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic92 _ _ _ _ Shared03.fact183 fact114 Shared03.fact200 («conditional_rule.sum-ctd-hfpp-left» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact132 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp3)) :=
  propLogic89 _ _ _ Shared03.fact203 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact133 : TopologicalSpace.SeparableSpace TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instSeparableSpace
private theorem fact134 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact133 («conditional_rule.countable-power-separable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact135 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp3)) :=
  have _h310 : Nontrivial TopologyByExample.OpenRigidDendrite := condition115
  have _h311 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic114 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact188 fact134 Shared03.fact183 fact114 Shared03.fact192 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact136 : FirstCountableTopology TopologyByExample.OpenRigidDendrite :=
  propLogic1 _ _ Shared03.fact187 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.OpenRigidDendrite)))
private theorem fact137 : FirstCountableTopology TopologyByExample.SorgenfreyLine := TopologyByExample.SorgenfreyLine.instFirstCountableTopology
private theorem fact138 : FirstCountableTopology (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact137 («conditional_rule.countable-power-first-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact139 : FirstCountableTopology (sp3) :=
  propLogic85 _ _ _ fact136 fact138 («conditional_rule.sum-first-countable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact140 : T0Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact111 («conditional_rule.countable-power-t0» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact141 : T0Space (sp3) :=
  propLogic85 _ _ _ Shared03.fact204 fact140 («conditional_rule.sum-t0» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact142 : ¬(SecondCountableTopology TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_secondCountableTopology
private theorem fact143 : ¬(TopologicalSpace.MetrizableSpace TopologyByExample.SorgenfreyLine) :=
  propLogic3 _ _ _ fact133 fact142 (fun _ _ ↦ «conditional_rule.separable-metrizable-implies-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact144 : ¬(TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic35 _ _ fact143 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact145 : ¬(TopologicalSpace.MetrizableSpace (sp3)) :=
  propLogic83 _ _ _ fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact146 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp3)) :=
  propLogic169 _ _ _ _ fact139 fact141 fact145 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp3)))
private theorem fact147 : T1Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact110 («conditional_rule.countable-power-t1» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact148 : T1Space (sp3) :=
  propLogic85 _ _ _ Shared03.fact184 fact147 («conditional_rule.sum-t1» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact149 : T2Space (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact102 («conditional_rule.countable-power-t2» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact150 : T2Space (sp3) :=
  propLogic85 _ _ _ Shared03.fact179 fact149 («conditional_rule.sum-t2» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact151 : ¬(SigmaCompactSpace TopologyByExample.SorgenfreyLine) := TopologyByExample.SorgenfreyLine.not_sigmaCompactSpace
private theorem fact152 : ¬(CompactSpace TopologyByExample.SorgenfreyLine) :=
  propLogic2 _ _ fact151 (fun _ ↦ «conditional_rule.compact-implies-sigma-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact153 : ¬(CompactSpace (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic35 _ _ fact152 («conditional_rule.countable-power-compact» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact154 : ¬(CompactSpace (sp3)) :=
  propLogic83 _ _ _ fact153 («conditional_rule.sum-compact» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact155 : ¬(SecondCountableTopology (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic35 _ _ fact142 («conditional_rule.countable-power-second-countable» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact156 : ¬(Finite (ℕ → TopologyByExample.SorgenfreyLine)) :=
  propLogic2 _ _ fact155 (fun _ ↦ «conditional_rule.finite-implies-second-countable» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact157 : ¬(Finite (sp3)) :=
  propLogic83 _ _ _ fact156 («conditional_rule.sum-finite» (X := (TopologyByExample.OpenRigidDendrite)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact158 : ¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact35 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact159 : ¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact22 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact160 : ¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact20 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact161 : ¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact8 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact162 : ¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact21 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact163 : ¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic99 _ _ _ Shared01.fact11 («conditional_rule.sum-compact-open-homeo-group-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact164 : LocallyPathConnectedSpace Prop := TopologyByExample.Sierpinski.locallyPathConnectedSpace
private theorem fact165 : LocallyConnectedSpace Prop :=
  propLogic1 _ _ fact164 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (Prop)))
private theorem fact166 : LocallyConnectedSpace (ℕ × Prop) :=
  propLogic19 _ _ _ Shared02.fact140 fact165 (fun _ _ ↦ «conditional_rule.product-locally-connected.forward» (X := (ℕ)) (Y := (Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition167 : Nonempty (ℕ → ℕ) := by
  have h368 : Nonempty (ℕ → ℕ) := inferInstance
  exact h368
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition168 : Nonempty Prop := by
  have h372 : Nonempty Prop := inferInstance
  exact h372
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition169 : Nonempty (ℕ × Prop) := by
  have h371 : Nonempty ℕ := condition1
  let : Nonempty ℕ := h371
  have h373 : Nonempty Prop := condition168
  let : Nonempty Prop := h373
  have h370 : Nonempty (ℕ × Prop) := inferInstance
  exact h370
private theorem fact170 : ¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h369 : Nonempty (ℕ → ℕ) := condition167
  have _h374 : Nonempty (ℕ × Prop) := condition169
  propLogic104 _ _ _ Shared01.fact31 fact166 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact171 : T0Space (ℕ × Prop) :=
  propLogic19 _ _ _ Shared03.fact279 Shared01.fact295 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact172 : T0Space ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic102 _ _ _ Shared01.fact4 fact171 («conditional_rule.sum-t0» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact173 : ¬(T1Space (ℕ × Prop)) :=
  have _h383 : Nonempty ℕ := condition1
  have _h384 : Nonempty Prop := condition168
  propLogic147 _ _ _ Shared01.fact296 («conditional_rule.product-t1» (X := (ℕ)) (Y := (Prop)))
private theorem fact174 : ¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact173 («conditional_rule.sum-t1» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact175 : ¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic13 _ _ _ fact172 fact174 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact176 : ¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  have _h390 : Nonempty (ℕ → ℕ) := condition167
  have _h391 : Nonempty (ℕ × Prop) := condition169
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact177 : ¬(TotallySeparatedSpace (ℕ × Prop)) :=
  have _h395 : Nonempty ℕ := condition1
  have _h396 : Nonempty Prop := condition168
  propLogic147 _ _ _ Shared01.fact312 («conditional_rule.product-totally-separated» (X := (ℕ)) (Y := (Prop)))
private theorem fact178 : ¬(TotallySeparatedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact177 («conditional_rule.sum-totally-separated» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact179 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic90 _ _ _ fact176 fact178 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact180 : ¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic101 _ _ _ Shared01.fact7 («conditional_rule.sum-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact181 : ¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic91 _ _ _ fact176 fact180 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))) (h2 := h2))
private theorem fact182 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ × Prop) :=
  propLogic19 _ _ _ Shared02.fact138 Shared01.fact304 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ)) (Y := (Prop)))
private theorem fact183 : TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)) :=
  propLogic47 _ _ _ Shared01.fact27 fact182 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact184 : TopologyByExample.ScatteredSpace (ℕ × Prop) :=
  propLogic19 _ _ _ Shared03.fact278 Shared01.fact309 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ)) (Y := (Prop)))
private theorem fact185 : ¬(DiscreteTopology (ℕ × Prop)) :=
  have _h413 : Nonempty ℕ := condition1
  propLogic24 _ _ Shared01.fact302 («conditional_rule.product-discrete-second-factor» (X := (ℕ)) (Y := (Prop)))
private theorem fact186 : ¬(TopologyByExample.OpenOrbitsSpace (ℕ × Prop)) :=
  propLogic10 _ _ _ fact184 fact185 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (ℕ × Prop)))
private theorem fact187 : ¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact186 («conditional_rule.sum-open-orbits» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact188 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (ℕ × Prop)) :=
  have _h419 : Nonempty ℕ := condition1
  have _h420 : Nonempty Prop := condition168
  propLogic146 _ _ _ Shared02.fact139 («conditional_rule.product-hfpp-reflects» (X := (ℕ)) (Y := (Prop)))
private theorem fact189 : ¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic103 _ _ _ Shared01.fact29 fact188 («conditional_rule.sum-hfpp-reflects» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact190 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ × Prop)) :=
  propLogic4 _ _ fact186 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (ℕ × Prop)))
private theorem fact191 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact190 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact192 : SecondCountableTopology (ℕ × Prop) :=
  propLogic19 _ _ _ Shared02.fact146 Shared01.fact310 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (ℕ)) (Y := (Prop)))
private theorem fact193 : ¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic170 _ _ _ _ _ _ _ Shared01.fact16 fact192 fact184 fact185 («conditional_rule.sum-not-cdh-scattered-not-discrete» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact194 : ¬(CompletelyRegularSpace (ℕ × Prop)) :=
  have _h434 : Nonempty ℕ := condition1
  have _h435 : Nonempty Prop := condition168
  propLogic147 _ _ _ Shared01.fact299 («conditional_rule.product-completely-regular» (X := (ℕ)) (Y := (Prop)))
private theorem fact195 : ¬(CompletelyRegularSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact194 («conditional_rule.sum-completely-regular» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact196 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic2 _ _ fact195 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := ((ℕ → ℕ) ⊕ (ℕ × Prop))))
private theorem fact197 : ¬(T2Space (ℕ × Prop)) :=
  have _h441 : Nonempty ℕ := condition1
  have _h442 : Nonempty Prop := condition168
  propLogic147 _ _ _ Shared01.fact305 («conditional_rule.product-t2» (X := (ℕ)) (Y := (Prop)))
private theorem fact198 : ¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact197 («conditional_rule.sum-t2» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact199 : ¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic101 _ _ _ Shared01.fact10 («conditional_rule.sum-compact» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact200 : ¬(TopologicalSpace.MetrizableSpace (ℕ × Prop)) :=
  have _h449 : Nonempty ℕ := condition1
  have _h450 : Nonempty Prop := condition168
  propLogic147 _ _ _ Shared01.fact306 («conditional_rule.product-metrizable» (X := (ℕ)) (Y := (Prop)))
private theorem fact201 : ¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic110 _ _ _ fact200 («conditional_rule.sum-metrizable» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
private theorem fact202 : ¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop))) :=
  propLogic101 _ _ _ Shared01.fact19 («conditional_rule.sum-finite» (X := (ℕ → ℕ)) (Y := (ℕ × Prop)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition203 : Nonempty TopologyByExample.Appert := by
  have h456 : Nonempty TopologyByExample.Appert := by nonempty_of_literal (TopologyByExample.Appert.not_extremallyDisconnected)
  exact h456
private theorem fact204 : ¬(TopologyByExample.RigidSpace (sp9)) :=
  have _h457 : Nonempty TopologyByExample.Appert := condition203
  have _h458 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared00.fact29 («conditional_rule.product-rigid-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact205 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp9)) :=
  have _h461 : Nonempty TopologyByExample.Appert := condition203
  have _h462 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared00.fact22 («conditional_rule.product-finite-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact206 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp9)) :=
  have _h465 : Nonempty TopologyByExample.Appert := condition203
  have _h466 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared00.fact21 («conditional_rule.product-countable-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact207 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp9)) :=
  have _h469 : Nonempty TopologyByExample.Appert := condition203
  have _h470 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared00.fact9 («conditional_rule.product-abelian-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact208 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp9)) :=
  have _h473 : Nonempty TopologyByExample.Appert := condition203
  have _h474 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic93 _ _ _ Shared00.fact32 («conditional_rule.product-torsion-homeo-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact209 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp9)) :=
  have _h477 : Nonempty TopologyByExample.Appert := condition203
  propLogic168 _ _ _ _ Shared00.fact3 fact23 fact4 («conditional_rule.product-compact-open-homeo-group-second-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact210 : TopologyByExample.ScatteredSpace (sp9) :=
  propLogic14 _ _ _ Shared00.fact1 fact69 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact211 : ¬(DiscreteTopology (sp9)) :=
  have _h483 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic41 _ _ Shared00.fact6 («conditional_rule.product-discrete-first-factor» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact212 : ¬(TopologyByExample.HomogeneousSpace (sp9)) :=
  propLogic17 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp9)))
private theorem fact213 : ¬(TopologyByExample.BihomogeneousSpace (sp9)) :=
  propLogic2 _ _ fact212 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp9)))
private theorem fact214 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact213 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp9)))
private theorem fact215 : ¬(PreconnectedSpace (sp9)) :=
  have _h492 : Nonempty TopologyByExample.Appert := condition203
  have _h493 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared00.fact16 («conditional_rule.product-connected» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact216 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp9)) :=
  propLogic91 _ _ _ fact215 fact211 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp9)) (h2 := h2))
private theorem fact217 : TopologyByExample.FinitelyManyOrbitsSpace (sp9) :=
  propLogic14 _ _ _ Shared00.fact23 fact14 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact218 : ¬(TopologyByExample.OpenOrbitsSpace (sp9)) :=
  propLogic10 _ _ _ fact210 fact211 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp9)))
private theorem fact219 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp9)) :=
  have _h501 : Nonempty TopologyByExample.Appert := condition203
  have _h502 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic81 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact220 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp9)) :=
  propLogic4 _ _ fact218 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp9)))
private theorem fact221 : Countable (sp9) :=
  propLogic14 _ _ _ Shared00.fact17 fact18 (fun _ _ ↦ «conditional_rule.product-countable.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact222 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp9)) :=
  propLogic30 _ _ _ fact221 fact211 (fun _ h2 ↦ «conditional_rule.countable-not-discrete-not-cdh» (X := (sp9)) (h2 := h2))
private theorem fact223 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp9)) :=
  propLogic2 _ _ fact213 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp9)))
private theorem fact224 : T1Space (sp9) :=
  propLogic14 _ _ _ Shared00.fact4 fact22 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact225 : T2Space (sp9) :=
  propLogic14 _ _ _ Shared00.fact3 fact23 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact226 : ¬(CompactSpace (sp9)) :=
  have _h517 : Nonempty TopologyByExample.Appert := condition203
  have _h518 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared00.fact12 («conditional_rule.product-compact» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact227 : ¬(TopologicalSpace.MetrizableSpace (sp9)) :=
  have _h521 : Nonempty TopologyByExample.Appert := condition203
  have _h522 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared00.fact27 («conditional_rule.product-metrizable» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact228 : ¬(Finite (sp9)) :=
  have _h525 : Nonempty TopologyByExample.Appert := condition203
  have _h526 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic89 _ _ _ Shared00.fact8 («conditional_rule.product-finite» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
private theorem fact229 : T0Space (sp9) :=
  propLogic14 _ _ _ Shared00.fact31 fact28 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.Appert)) (Y := (ℕ × OnePoint ℕ)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition230 : Nonempty TopologyByExample.FortTwoToC.Space := by
  have h532 : Nonempty TopologyByExample.FortTwoToC.Space := TopologyByExample.FortTwoToC.nonempty
  exact h532
private theorem fact231 : ¬(TopologyByExample.RigidSpace (sp8)) :=
  have _h531 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h533 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact3 («conditional_rule.product-rigid-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact232 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp8)) :=
  have _h536 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h537 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact5 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact233 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp8)) :=
  have _h540 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h541 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact6 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact234 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp8)) :=
  have _h544 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h545 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact7 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact235 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp8)) :=
  have _h548 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h549 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact8 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact236 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp8)) :=
  have _h552 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic119 _ _ _ _ fact23 Shared01.fact141 fact4 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact237 : TopologyByExample.ScatteredSpace (sp8) :=
  propLogic47 _ _ _ fact69 Shared01.fact138 (fun _ _ ↦ «conditional_rule.product-scattered.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact238 : ¬(DiscreteTopology (sp8)) :=
  have _h558 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic41 _ _ fact19 («conditional_rule.product-discrete-first-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact239 : ¬(TopologyByExample.HomogeneousSpace (sp8)) :=
  propLogic17 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.homogeneous-scattered-implies-discrete» (X := (sp8)))
private theorem fact240 : ¬(TopologyByExample.BihomogeneousSpace (sp8)) :=
  propLogic2 _ _ fact239 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp8)))
private theorem fact241 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact240 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (sp8)))
private theorem fact242 : ¬(PreconnectedSpace (sp8)) :=
  have _h567 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h568 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic101 _ _ _ fact25 («conditional_rule.product-connected» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact243 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp8)) :=
  propLogic91 _ _ _ fact242 fact238 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp8)) (h2 := h2))
private theorem fact244 : TopologyByExample.FinitelyManyOrbitsSpace (sp8) :=
  propLogic47 _ _ _ fact14 Shared01.fact154 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact245 : ¬(TopologyByExample.OpenOrbitsSpace (sp8)) :=
  propLogic10 _ _ _ fact237 fact238 (fun _ _ ↦ «conditional_rule.scattered-open-orbits-implies-discrete» (X := (sp8)))
private theorem fact246 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp8)) :=
  have _h576 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h577 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic99 _ _ _ fact15 («conditional_rule.product-hfpp-reflects» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact247 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp8)) :=
  propLogic4 _ _ fact245 (fun _ ↦ «conditional_rule.slh-implies-open-orbits» (X := (sp8)))
private theorem fact248 : ¬(TopologicalSpace.SeparableSpace (sp8)) :=
  have _h583 : Nonempty (ℕ × OnePoint ℕ) := condition62
  propLogic41 _ _ Shared01.fact164 («conditional_rule.product-separable-second-factor» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact249 : TopologyByExample.CountableDenseHomogeneousSpace (sp8) :=
  propLogic53 _ _ fact248 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp8)) (h1 := h1))
private theorem fact250 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp8)) :=
  propLogic2 _ _ fact240 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp8)))
private theorem fact251 : T1Space (sp8) :=
  propLogic47 _ _ _ fact22 Shared01.fact142 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact252 : T2Space (sp8) :=
  propLogic47 _ _ _ fact23 Shared01.fact141 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact253 : ¬(CompactSpace (sp8)) :=
  have _h593 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h594 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic101 _ _ _ fact24 («conditional_rule.product-compact» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact254 : ¬(TopologicalSpace.MetrizableSpace (sp8)) :=
  have _h597 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h598 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic110 _ _ _ Shared01.fact160 («conditional_rule.product-metrizable» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact255 : ¬(Finite (sp8)) :=
  have _h601 : Nonempty (ℕ × OnePoint ℕ) := condition62
  have _h602 : Nonempty TopologyByExample.FortTwoToC.Space := condition230
  propLogic101 _ _ _ fact27 («conditional_rule.product-finite» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
private theorem fact256 : T0Space (sp8) :=
  propLogic47 _ _ _ fact28 Shared01.fact166 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ × OnePoint ℕ)) (Y := (TopologyByExample.FortTwoToC.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition257 : Nonempty (ℕ → WithDiscreteTopology ℝ) := by
  have h607 : Nonempty (ℕ → WithDiscreteTopology ℝ) := inferInstance
  exact h607
private theorem fact258 : ¬(TopologyByExample.RigidSpace (sp4)) :=
  have _h608 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h609 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact41 («conditional_rule.product-rigid-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact259 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp4)) :=
  have _h612 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h613 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact33 («conditional_rule.product-finite-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact260 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp4)) :=
  have _h616 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h617 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact27 («conditional_rule.product-countable-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact261 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp4)) :=
  have _h620 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h621 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact1 («conditional_rule.product-abelian-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact262 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp4)) :=
  have _h624 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h625 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact47 («conditional_rule.product-torsion-homeo-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact263 : ¬(TopologyByExample.CompactOpenHomeoGroup (sp4)) :=
  have _h628 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic119 _ _ _ _ Shared02.fact11 fact149 Shared02.fact18 («conditional_rule.product-compact-open-homeo-group-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact264 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact104 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact265 : TopologyByExample.HomogeneousSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact15 fact264 (fun _ _ ↦ «conditional_rule.product-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact266 : TopologyByExample.StronglyTwoHomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic7 _ _ _ fact112 fact104 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact267 : TopologyByExample.BihomogeneousSpace TopologyByExample.SorgenfreyLine :=
  propLogic1 _ _ fact266 (fun _ ↦ «conditional_rule.strongly-2-homogeneous-implies-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact268 : TopologyByExample.BihomogeneousSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact267 (fun _ ↦ «conditional_rule.countable-power-bihomogeneous» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact269 : TopologyByExample.BihomogeneousSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact4 fact268 (fun _ _ ↦ «conditional_rule.product-bihomogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact270 : TotallySeparatedSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact112 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact271 : TotallySeparatedSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact51 fact270 (fun _ _ ↦ «conditional_rule.product-totally-separated.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact272 : TopologyByExample.StronglyTwoHomogeneousSpace (sp4) :=
  propLogic7 _ _ _ fact271 fact265 (fun _ _ ↦ «conditional_rule.homogeneous-totally-separated-implies-strongly-2-homogeneous» (X := (sp4)))
private theorem fact273 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp4)) :=
  have _h649 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h650 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic120 _ _ _ _ _ Shared02.fact15 Shared02.fact52 («conditional_rule.product-not-uniquely-homogeneous» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact274 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic1 _ _ fact264 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact275 : TopologyByExample.FinitelyManyOrbitsSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact34 fact274 (fun _ _ ↦ «conditional_rule.product-finitely-many-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact276 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic0 _ _ fact264 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact277 : TopologyByExample.OpenOrbitsSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact40 fact276 (fun _ _ ↦ «conditional_rule.product-open-orbits» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact278 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp4)) :=
  have _h661 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h662 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic99 _ _ _ Shared02.fact36 («conditional_rule.product-hfpp-reflects» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact279 : ZeroDimensionalSpace (ℕ → TopologyByExample.SorgenfreyLine) :=
  propLogic33 _ _ fact103 («conditional_rule.countable-power-zero-dimensional» (X := (TopologyByExample.SorgenfreyLine)))
private theorem fact280 : ZeroDimensionalSpace (sp4) :=
  propLogic47 _ _ _ Shared02.fact13 fact279 (fun _ _ ↦ «conditional_rule.product-zero-dimensional.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact281 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp4) :=
  propLogic7 _ _ _ fact280 fact277 (fun _ _ ↦ «conditional_rule.open-orbits-zero-dimensional-implies-strongly-locally-homogeneous» (X := (sp4)))
private theorem fact282 : ¬(TopologicalSpace.SeparableSpace (sp4)) :=
  have _h672 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic41 _ _ Shared02.fact25 («conditional_rule.product-separable-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact283 : TopologyByExample.CountableDenseHomogeneousSpace (sp4) :=
  propLogic53 _ _ fact282 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp4)) (h1 := h1))
private theorem fact284 : FirstCountableTopology (WithDiscreteTopology ℝ) :=
  propLogic1 _ _ Shared02.fact9 (fun _ ↦ «conditional_rule.metrizable-implies-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact285 : FirstCountableTopology (ℕ → WithDiscreteTopology ℝ) :=
  propLogic33 _ _ fact284 («conditional_rule.countable-power-first-countable» (X := (WithDiscreteTopology ℝ)))
private theorem fact286 : FirstCountableTopology (sp4) :=
  propLogic47 _ _ _ fact285 fact138 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact287 : T0Space (sp4) :=
  propLogic47 _ _ _ Shared02.fact44 fact140 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact288 : ¬(TopologicalSpace.MetrizableSpace (sp4)) :=
  have _h685 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h686 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic110 _ _ _ fact144 («conditional_rule.product-metrizable» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact289 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp4)) :=
  propLogic169 _ _ _ _ fact286 fact287 fact288 (fun _ _ _ ↦ «conditional_rule.first-countable-t0-admits-group-implies-metrizable» (X := (sp4)))
private theorem fact290 : T1Space (sp4) :=
  propLogic47 _ _ _ Shared02.fact46 fact147 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact291 : T2Space (sp4) :=
  propLogic47 _ _ _ Shared02.fact11 fact149 (fun _ _ ↦ «conditional_rule.product-t2.forward» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact292 : ¬(CompactSpace (sp4)) :=
  have _h694 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h695 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic101 _ _ _ Shared02.fact8 («conditional_rule.product-compact» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact293 : ¬(PreconnectedSpace (sp4)) :=
  have _h698 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h699 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic101 _ _ _ Shared02.fact21 («conditional_rule.product-connected» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact294 : ¬(DiscreteTopology (sp4)) :=
  have _h702 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic41 _ _ Shared02.fact28 («conditional_rule.product-discrete-first-factor» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact295 : ¬(Finite (sp4)) :=
  have _h705 : Nonempty (ℕ → WithDiscreteTopology ℝ) := condition257
  have _h706 : Nonempty (ℕ → TopologyByExample.SorgenfreyLine) := condition116
  propLogic101 _ _ _ Shared02.fact32 («conditional_rule.product-finite» (X := (ℕ → WithDiscreteTopology ℝ)) (Y := (ℕ → TopologyByExample.SorgenfreyLine)))
private theorem fact296 : ¬(TopologyByExample.RigidSpace (sp0)) :=
  propLogic93 _ _ _ Shared00.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact297 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact298 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact299 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact129 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact300 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp0)) :=
  propLogic93 _ _ _ Shared00.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition301 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := by
  have h720 : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := TopologyByExample.DiscreteSourceCardinalities.ordinalSpace_uncountable
  let : Uncountable TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h720
  have h721 : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h720
    exact (inferInstance))
  let : Infinite TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := h721
  have h719 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := (by
    let X := TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace
    let h_uncountable := h720
    let h_infinite := h721
    exact (inferInstance))
  exact h719
private theorem fact302 : TopologyByExample.CompactOpenHomeoGroup (sp0) :=
  have _h722 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  have _h723 : Nonempty TopologyByExample.OpenRigidDendrite := condition119
  propLogic118 _ _ _ _ _ Shared00.fact127 Shared00.fact134 Shared03.fact180 Shared03.fact199 («conditional_rule.sum-dn-compact-open» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact303 : ¬(TopologyByExample.HomogeneousSpace (sp0)) :=
  have _h726 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  have _h727 : Nontrivial TopologyByExample.OpenRigidDendrite := condition115
  propLogic95 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact156 Shared03.fact183 («conditional_rule.sum-td-connected-symmetry» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact304 : ¬(TopologyByExample.BihomogeneousSpace (sp0)) :=
  propLogic2 _ _ fact303 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp0)))
private theorem fact305 : ¬(PreconnectedSpace (sp0)) :=
  have _h733 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  have _h734 : Nonempty TopologyByExample.OpenRigidDendrite := condition119
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact306 : ¬(TotallySeparatedSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact208 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact307 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp0)) :=
  propLogic90 _ _ _ fact305 fact306 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp0)) (h2 := h2))
private theorem fact308 : ¬(DiscreteTopology (sp0)) :=
  propLogic83 _ _ _ Shared03.fact197 («conditional_rule.sum-discrete» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact309 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp0)) :=
  propLogic91 _ _ _ fact305 fact308 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp0)) (h2 := h2))
private theorem fact310 : ¬(TopologyByExample.FinitelyManyOrbitsSpace (sp0)) :=
  have _h744 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  have _h745 : Nonempty TopologyByExample.OpenRigidDendrite := condition119
  propLogic125 _ _ _ _ Shared00.fact127 Shared03.fact199 Shared03.fact198 («conditional_rule.sum-dn-finitely-many-orbits-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact311 : ¬(TopologyByExample.OpenOrbitsSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact202 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact312 : TopologyByExample.HomeomorphismFixedPointProperty (sp0) :=
  have _h750 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  have _h751 : Nonempty TopologyByExample.OpenRigidDendrite := condition119
  propLogic106 _ _ _ _ Shared00.fact127 Shared03.fact200 Shared03.fact199 («conditional_rule.sum-dn-hfpp-right» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact313 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp0)) :=
  propLogic83 _ _ _ Shared03.fact203 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact314 : ¬(TopologicalSpace.SeparableSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact315 : TopologyByExample.CountableDenseHomogeneousSpace (sp0) :=
  propLogic53 _ _ fact314 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp0)) (h1 := h1))
private theorem fact316 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp0)) :=
  propLogic2 _ _ fact304 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp0)))
private theorem fact317 : T1Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact152 Shared03.fact184 («conditional_rule.sum-t1» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact318 : T2Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact151 Shared03.fact179 («conditional_rule.sum-t2» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact319 : ¬(CompactSpace (sp0)) :=
  propLogic89 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact320 : TopologicalSpace.MetrizableSpace (sp0) :=
  propLogic85 _ _ _ Shared00.fact144 Shared03.fact201 («conditional_rule.sum-metrizable» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact321 : ¬(Finite (sp0)) :=
  propLogic89 _ _ _ Shared00.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact322 : T0Space (sp0) :=
  propLogic85 _ _ _ Shared00.fact150 Shared03.fact204 («conditional_rule.sum-t0» (X := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) (Y := (TopologyByExample.OpenRigidDendrite)))
private theorem fact323 : ¬(TopologyByExample.RigidSpace (sp1)) :=
  propLogic107 _ _ _ Shared00.fact147 («conditional_rule.sum-not-rigid-clauses» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact324 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ _ Shared00.fact138 («conditional_rule.sum-finite-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact325 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ _ Shared00.fact137 («conditional_rule.sum-countable-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact326 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ _ Shared00.fact129 («conditional_rule.sum-abelian-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact327 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp1)) :=
  propLogic107 _ _ _ Shared00.fact153 («conditional_rule.sum-torsion-homeo-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition328 : Nontrivial TopologyByExample.FourPointCrown := by
  have h784 : Nontrivial TopologyByExample.FourPointCrown := inferInstance
  exact h784
private theorem fact329 : TopologyByExample.CompactOpenHomeoGroup (sp1) :=
  have _h785 : Nontrivial TopologyByExample.FourPointCrown := condition328
  have _h786 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic108 _ _ _ _ _ Shared03.fact134 Shared00.fact156 Shared03.fact128 Shared00.fact134 («conditional_rule.sum-ctd-compact-open» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact330 : ¬(TopologyByExample.HomogeneousSpace (sp1)) :=
  have _h789 : Nontrivial TopologyByExample.FourPointCrown := condition328
  have _h790 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic109 _ _ _ _ _ _ _ _ _ _ _ Shared03.fact134 Shared00.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact331 : T0Space (sp1) :=
  propLogic102 _ _ _ Shared03.fact129 Shared00.fact150 («conditional_rule.sum-t0» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact332 : ¬(T1Space (sp1)) :=
  propLogic101 _ _ _ Shared03.fact130 («conditional_rule.sum-t1» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact333 : ¬(TopologyByExample.BihomogeneousSpace (sp1)) :=
  propLogic13 _ _ _ fact331 fact332 (fun _ _ ↦ «conditional_rule.t0-bihomogeneous-implies-t1» (X := (sp1)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition334 : Nonempty TopologyByExample.FourPointCrown := by
  have h800 : Nonempty TopologyByExample.FourPointCrown := inferInstance
  exact h800
private theorem fact335 : ¬(PreconnectedSpace (sp1)) :=
  have _h801 : Nonempty TopologyByExample.FourPointCrown := condition334
  have _h802 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact336 : ¬(TotallySeparatedSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact151 («conditional_rule.sum-totally-separated» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact337 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp1)) :=
  propLogic90 _ _ _ fact335 fact336 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp1)) (h2 := h2))
private theorem fact338 : ¬(DiscreteTopology (sp1)) :=
  propLogic101 _ _ _ Shared03.fact139 («conditional_rule.sum-discrete» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact339 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp1)) :=
  propLogic91 _ _ _ fact335 fact338 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp1)) (h2 := h2))
private theorem fact340 : TopologyByExample.FinitelyManyOrbitsSpace (sp1) :=
  propLogic47 _ _ _ Shared03.fact141 Shared00.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact341 : ¬(TopologyByExample.OpenOrbitsSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact145 («conditional_rule.sum-open-orbits» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact342 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp1)) :=
  propLogic103 _ _ _ Shared03.fact142 Shared00.fact142 («conditional_rule.sum-hfpp-reflects» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact343 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact149 («conditional_rule.sum-strongly-locally-homogeneous» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact344 : ¬(TopologicalSpace.SeparableSpace (sp1)) :=
  propLogic110 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact345 : TopologyByExample.CountableDenseHomogeneousSpace (sp1) :=
  propLogic53 _ _ fact344 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp1)) (h1 := h1))
private theorem fact346 : ¬(CompletelyRegularSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact133 («conditional_rule.sum-completely-regular» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact347 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp1)) :=
  propLogic2 _ _ fact346 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp1)))
private theorem fact348 : ¬(T2Space (sp1)) :=
  propLogic101 _ _ _ Shared03.fact143 («conditional_rule.sum-t2» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact349 : ¬(CompactSpace (sp1)) :=
  propLogic110 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact350 : ¬(TopologicalSpace.MetrizableSpace (sp1)) :=
  propLogic101 _ _ _ Shared03.fact144 («conditional_rule.sum-metrizable» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact351 : ¬(Finite (sp1)) :=
  propLogic110 _ _ _ Shared00.fact128 («conditional_rule.sum-finite» (X := (TopologyByExample.FourPointCrown)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact352 : ¬(TopologyByExample.RigidSpace (sp2)) :=
  propLogic93 _ _ _ Shared00.fact123 («conditional_rule.sum-not-rigid-clauses» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact353 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp2)) :=
  propLogic93 _ _ _ Shared00.fact115 («conditional_rule.sum-finite-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact354 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp2)) :=
  propLogic93 _ _ _ Shared00.fact112 («conditional_rule.sum-countable-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact355 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp2)) :=
  propLogic93 _ _ _ Shared00.fact102 («conditional_rule.sum-abelian-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact356 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp2)) :=
  propLogic93 _ _ _ Shared00.fact125 («conditional_rule.sum-torsion-homeo-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition357 : Nontrivial (CofiniteTopology ℕ) := by
  have h847 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h847
  have h846 : Nontrivial (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h847
    exact (inferInstance))
  exact h846
private theorem fact358 : TopologyByExample.CompactOpenHomeoGroup (sp2) :=
  have _h848 : Nontrivial (CofiniteTopology ℕ) := condition357
  have _h849 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic82 _ _ _ _ _ Shared00.fact111 Shared00.fact156 Shared00.fact104 Shared00.fact134 («conditional_rule.sum-ctd-compact-open» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact359 : ¬(TopologyByExample.HomogeneousSpace (sp2)) :=
  have _h852 : Nontrivial (CofiniteTopology ℕ) := condition357
  have _h853 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic87 _ _ _ _ _ _ _ _ _ _ _ Shared00.fact111 Shared00.fact156 («conditional_rule.sum-connected-td-symmetry» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact360 : ¬(TopologyByExample.BihomogeneousSpace (sp2)) :=
  propLogic2 _ _ fact359 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp2)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty (CofiniteTopology ℕ) := by
  have h860 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h860
  have h859 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h860
    exact (inferInstance))
  exact h859
private theorem fact362 : ¬(PreconnectedSpace (sp2)) :=
  have _h861 : Nonempty (CofiniteTopology ℕ) := condition361
  have _h862 : Nonempty TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace := condition301
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact363 : ¬(TotallySeparatedSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact126 («conditional_rule.sum-totally-separated» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact364 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp2)) :=
  propLogic90 _ _ _ fact362 fact363 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp2)) (h2 := h2))
private theorem fact365 : ¬(DiscreteTopology (sp2)) :=
  propLogic89 _ _ _ Shared00.fact101 («conditional_rule.sum-discrete» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact366 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp2)) :=
  propLogic91 _ _ _ fact362 fact365 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp2)) (h2 := h2))
private theorem fact367 : TopologyByExample.FinitelyManyOrbitsSpace (sp2) :=
  propLogic14 _ _ _ Shared00.fact118 Shared00.fact140 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact368 : TopologyByExample.OpenOrbitsSpace (sp2) :=
  propLogic85 _ _ _ Shared00.fact122 Shared00.fact146 («conditional_rule.sum-open-orbits» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact369 : ¬(TopologyByExample.HomeomorphismFixedPointProperty (sp2)) :=
  propLogic97 _ _ _ Shared00.fact119 Shared00.fact142 («conditional_rule.sum-hfpp-reflects» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact370 : TopologyByExample.StronglyLocallyHomogeneousSpace (sp2) :=
  propLogic85 _ _ _ Shared00.fact97 Shared00.fact145 («conditional_rule.sum-strongly-locally-homogeneous» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact371 : ¬(TopologicalSpace.SeparableSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact149 («conditional_rule.sum-separable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact372 : TopologyByExample.CountableDenseHomogeneousSpace (sp2) :=
  propLogic53 _ _ fact371 (fun h1 ↦ «conditional_rule.not-separable-implies-countable-dense-homogeneous» (X := (sp2)) (h1 := h1))
private theorem fact373 : ¬(CompletelyRegularSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact110 («conditional_rule.sum-completely-regular» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact374 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp2)) :=
  propLogic2 _ _ fact373 (fun _ ↦ «conditional_rule.admits-group-implies-completely-regular» (X := (sp2)))
private theorem fact375 : T1Space (sp2) :=
  propLogic85 _ _ _ Shared00.fact98 Shared00.fact152 («conditional_rule.sum-t1» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact376 : ¬(T2Space (sp2)) :=
  propLogic89 _ _ _ Shared00.fact120 («conditional_rule.sum-t2» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact377 : ¬(CompactSpace (sp2)) :=
  propLogic83 _ _ _ Shared00.fact133 («conditional_rule.sum-compact» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact378 : ¬(TopologicalSpace.MetrizableSpace (sp2)) :=
  propLogic89 _ _ _ Shared00.fact121 («conditional_rule.sum-metrizable» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact379 : ¬(Finite (sp2)) :=
  propLogic89 _ _ _ Shared00.fact114 («conditional_rule.sum-finite» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
private theorem fact380 : T0Space (sp2) :=
  propLogic85 _ _ _ Shared00.fact99 Shared00.fact150 («conditional_rule.sum-t0» (X := (CofiniteTopology ℕ)) (Y := (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition381 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := by
  have h901 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := inferInstance
  exact h901
private theorem fact382 : ¬(TopologyByExample.RigidSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h902 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition381
  propLogic55 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact383 : ¬(TopologyByExample.RigidSpace (sp6)) :=
  propLogic99 _ _ _ fact382 («conditional_rule.sum-not-rigid-clauses» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact384 : ¬(TopologyByExample.CountableHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h908 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition381
  propLogic54 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact385 : ¬(TopologyByExample.FiniteHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic4 _ _ fact384 (fun _ ↦ «conditional_rule.finite-homeo-implies-countable-homeo» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact386 : ¬(TopologyByExample.FiniteHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ fact385 («conditional_rule.sum-finite-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact387 : ¬(TopologyByExample.CountableHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ fact384 («conditional_rule.sum-countable-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact388 : ¬(TopologyByExample.AbelianHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h916 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition381
  propLogic50 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact389 : ¬(TopologyByExample.AbelianHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ fact388 («conditional_rule.sum-abelian-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact390 : ¬(TopologyByExample.TorsionHomeomorphismGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h921 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition381
  propLogic56 _ _ _ _ («conditional_rule.countable-power-homeo-obstructions» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact391 : ¬(TopologyByExample.TorsionHomeomorphismGroup (sp6)) :=
  propLogic99 _ _ _ fact390 («conditional_rule.sum-torsion-homeo-reflects» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact392 : CompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact185 («conditional_rule.countable-power-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact393 : T2Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact206 («conditional_rule.countable-power-t2» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact394 : TopologyByExample.CompactOpenHomeoGroup (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic9 _ _ _ fact392 fact393 (fun _ _ ↦ «conditional_rule.compact-t2-implies-compact-open-homeo-group» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact395 : ¬(TopologyByExample.HasIsolatedPoint (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  have _h932 : Nontrivial TopologyByExample.PseudoArcConstruction.Space := condition381
  propLogic105 _ _ («conditional_rule.countable-power-nontrivial-clauses» (X := (TopologyByExample.PseudoArcConstruction.Space)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition396 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := by
  have h934 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := inferInstance
  exact h934
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition397 : Nonempty Unit := by
  have h936 : Nonempty Unit := inferInstance
  exact h936
private theorem fact398 : TopologyByExample.CompactOpenHomeoGroup (sp6) :=
  have _h935 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition396
  have _h937 : Nonempty Unit := condition397
  propLogic130 _ _ _ _ _ Shared01.fact198 fact394 Shared01.fact196 fact395 («conditional_rule.sum-nd-compact-open» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact399 : ¬(LocallyConnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic171 _ _ _ Shared02.fact194 («conditional_rule.countable-power-locally-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact400 : ¬(TopologyByExample.HomogeneousSpace (sp6)) :=
  have _h942 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition396
  have _h943 : Nonempty Unit := condition397
  propLogic104 _ _ _ fact399 Shared01.fact206 («conditional_rule.sum-locally-connected-mismatch-not-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact401 : ¬(TopologyByExample.BihomogeneousSpace (sp6)) :=
  propLogic2 _ _ fact400 (fun _ ↦ «conditional_rule.bihomogeneous-implies-homogeneous» (X := (sp6)))
private theorem fact402 : ¬(PreconnectedSpace (sp6)) :=
  have _h949 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition396
  have _h950 : Nonempty Unit := condition397
  propLogic88 _ («conditional_rule.sum-not-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact403 : ¬(TotallySeparatedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic35 _ _ Shared02.fact208 («conditional_rule.countable-power-totally-separated» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact404 : ¬(TotallySeparatedSpace (sp6)) :=
  propLogic101 _ _ _ fact403 («conditional_rule.sum-totally-separated» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact405 : ¬(TopologyByExample.StronglyTwoHomogeneousSpace (sp6)) :=
  propLogic90 _ _ _ fact402 fact404 (fun _ h2 ↦ «conditional_rule.strongly-2-homogeneous-not-connected-implies-totally-separated» (X := (sp6)) (h2 := h2))
private theorem fact406 : ¬(TopologyByExample.BiconnectedSpace TopologyByExample.PseudoArcConstruction.Space) := TopologyByExample.PseudoArcConstruction.not_biconnected
private theorem fact407 : ¬(Subsingleton TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic4 _ _ fact406 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact408 : ¬(DiscreteTopology (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic34 _ _ fact407 («conditional_rule.countable-power-discrete» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact409 : ¬(DiscreteTopology (sp6)) :=
  propLogic101 _ _ _ fact408 («conditional_rule.sum-discrete» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact410 : ¬(TopologyByExample.UniquelyHomogeneousSpace (sp6)) :=
  propLogic91 _ _ _ fact402 fact409 (fun _ h2 ↦ «conditional_rule.uniquely-homogeneous-not-connected-implies-discrete» (X := (sp6)) (h2 := h2))
private theorem fact411 : TopologyByExample.HomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ Shared02.fact196 (fun _ ↦ «conditional_rule.countable-power-homogeneous» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact412 : TopologyByExample.FinitelyManyOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic1 _ _ fact411 (fun _ ↦ «conditional_rule.homogeneous-implies-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact413 : TopologyByExample.FinitelyManyOrbitsSpace (sp6) :=
  propLogic47 _ _ _ fact412 Shared01.fact204 (fun _ _ ↦ «conditional_rule.sum-finitely-many-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact414 : TopologyByExample.OpenOrbitsSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic0 _ _ fact411 (fun _ ↦ «conditional_rule.homogeneous-implies-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact415 : TopologyByExample.OpenOrbitsSpace (sp6) :=
  propLogic102 _ _ _ fact414 Shared01.fact208 («conditional_rule.sum-open-orbits» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact416 : TopologyByExample.HomeomorphismFixedPointProperty (sp6) :=
  have _h976 : Nonempty (ℕ → TopologyByExample.PseudoArcConstruction.Space) := condition396
  have _h977 : Nonempty Unit := condition397
  propLogic106 _ _ _ _ Shared01.fact198 Shared01.fact205 fact395 («conditional_rule.sum-nd-hfpp-right» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact417 : TopologicalSpace.IsCompletelyMetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact188 («conditional_rule.countable-power-completely-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact418 : TopologicalSpace.SeparableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact191 («conditional_rule.countable-power-separable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact419 : PreconnectedSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact189 («conditional_rule.countable-power-connected» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact420 : LocallyCompactSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic68 _ _ _ Shared02.fact193 Shared02.fact185 («conditional_rule.countable-power-locally-compact» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact421 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic64 _ _ _ _ _ _ fact417 fact418 fact419 fact420 fact399 (fun _ _ _ _ _ ↦ «conditional_rule.connected-locally-compact-polish-cdh-implies-locally-connected» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact422 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic22 _ _ _ fact417 fact421 (fun _ _ ↦ «conditional_rule.completely-metrizable-strongly-locally-homogeneous-implies-cdh» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact423 : ¬(TopologyByExample.StronglyLocallyHomogeneousSpace (sp6)) :=
  propLogic101 _ _ _ fact422 («conditional_rule.sum-strongly-locally-homogeneous» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact424 : ¬(TopologyByExample.CountableDenseHomogeneousSpace (sp6)) :=
  propLogic172 _ _ _ _ _ _ _ _ _ _ fact418 Shared01.fact211 fact395 Shared01.fact198 fact421 («conditional_rule.sum-crowded-discrete-symmetry» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact425 : ¬(TopologyByExample.AdmitsTopologicalGroupStructure (sp6)) :=
  propLogic2 _ _ fact401 (fun _ ↦ «conditional_rule.admits-topological-group-structure-implies-bihomogeneous» (X := (sp6)))
private theorem fact426 : T1Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact204 («conditional_rule.countable-power-t1» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact427 : T1Space (sp6) :=
  propLogic102 _ _ _ fact426 Shared01.fact215 («conditional_rule.sum-t1» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact428 : T2Space (sp6) :=
  propLogic102 _ _ _ fact393 Shared01.fact214 («conditional_rule.sum-t2» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact429 : CompactSpace (sp6) :=
  propLogic102 _ _ _ fact392 Shared01.fact195 («conditional_rule.sum-compact» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact430 : TopologicalSpace.MetrizableSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact186 («conditional_rule.countable-power-metrizable» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact431 : TopologicalSpace.MetrizableSpace (sp6) :=
  propLogic102 _ _ _ fact430 Shared01.fact207 («conditional_rule.sum-metrizable» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact432 : T0Space (ℕ → TopologyByExample.PseudoArcConstruction.Space) :=
  propLogic33 _ _ Shared02.fact205 («conditional_rule.countable-power-t0» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact433 : ¬(TopologyByExample.ScatteredSpace (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic34 _ _ fact407 («conditional_rule.countable-power-scattered» (X := (TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact434 : ¬(Finite (ℕ → TopologyByExample.PseudoArcConstruction.Space)) :=
  propLogic3 _ _ _ fact432 fact433 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)))
private theorem fact435 : ¬(Finite (sp6)) :=
  propLogic101 _ _ _ fact434 («conditional_rule.sum-finite» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
private theorem fact436 : T0Space (sp6) :=
  propLogic102 _ _ _ fact432 Shared01.fact213 («conditional_rule.sum-t0» (X := (ℕ → TopologyByExample.PseudoArcConstruction.Space)) (Y := (Unit)))
-- 00000111101101111100110: discrete-naturals
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness26 : (¬(TopologyByExample.RigidSpace ℕ)) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ℕ)) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ℕ)) ∧ (TopologyByExample.CompactOpenHomeoGroup ℕ) ∧ (TopologyByExample.HomogeneousSpace ℕ) ∧ (TopologyByExample.BihomogeneousSpace ℕ) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ℕ) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ℕ)) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ℕ) ∧ (TopologyByExample.OpenOrbitsSpace ℕ) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ℕ)) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ℕ) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ℕ) ∧ (TopologyByExample.AdmitsTopologicalGroupStructure ℕ) ∧ (T1Space ℕ) ∧ (T2Space ℕ) ∧ (¬(CompactSpace ℕ)) ∧ (¬(PreconnectedSpace ℕ)) ∧ (TopologicalSpace.MetrizableSpace ℕ) ∧ (DiscreteTopology ℕ) ∧ (¬(Finite ℕ)) := ⟨Shared03.fact292, Shared03.fact289, Shared03.fact286, Shared03.fact275, Shared03.fact295, Shared03.fact282, Shared02.fact137, Shared02.fact126, fact0, Shared02.fact155, Shared02.fact138, Shared02.fact143, Shared02.fact139, Shared02.fact142, Shared02.fact133, Shared02.fact125, Shared02.fact150, Shared02.fact149, Shared02.fact127, Shared02.fact131, Shared02.fact141, Shared03.fact273, Shared03.fact274⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises26 : Core.studyRow (ℕ) = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  Core.mk_realises 3403232 (dec_false Shared03.fact292) (dec_false Shared03.fact289) (dec_false Shared03.fact286) (dec_false Shared03.fact275) (dec_false Shared03.fact295) (dec_true Shared03.fact282) (dec_true Shared02.fact137) (dec_true Shared02.fact126) (dec_true fact0) (dec_false Shared02.fact155) (dec_true Shared02.fact138) (dec_true Shared02.fact143) (dec_false Shared02.fact139) (dec_true Shared02.fact142) (dec_true Shared02.fact133) (dec_true Shared02.fact125) (dec_true Shared02.fact150) (dec_true Shared02.fact149) (dec_false Shared02.fact127) (dec_false Shared02.fact131) (dec_true Shared02.fact141) (dec_true Shared03.fact273) (dec_false Shared03.fact274)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow26 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3403232 : Nat).testBit i.val) :=
  ⟨(ℕ), inferInstance, Shared03.fact279, realises26⟩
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
-- 00000100001010100011000: open-extension(discrete-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness61 : (¬(TopologyByExample.RigidSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CompactOpenHomeoGroup (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.HomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (PreconnectedSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ))) ∧ (¬(TopologicalSpace.MetrizableSpace (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(DiscreteTopology (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)))) := ⟨fact31, fact34, fact35, fact36, fact38, fact39, fact41, fact44, fact45, fact46, fact47, fact48, fact49, fact50, fact52, fact54, fact43, fact55, fact56, fact57, fact58, fact59, fact60⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises61 : Core.studyRow (TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)) = (fun i ↦ (807968 : Nat).testBit i.val) :=
  Core.mk_realises 807968 (dec_false fact31) (dec_false fact34) (dec_false fact35) (dec_false fact36) (dec_false fact38) (dec_true fact39) (dec_false fact41) (dec_false fact44) (dec_false fact45) (dec_false fact46) (dec_true fact47) (dec_false fact48) (dec_true fact49) (dec_false fact50) (dec_true fact52) (dec_false fact54) (dec_false fact43) (dec_false fact55) (dec_true fact56) (dec_true fact57) (dec_false fact58) (dec_false fact59) (dec_false fact60)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow61 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (807968 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (WithDiscreteTopology ℝ)), inferInstance, fact42, realises61⟩
-- 00000000000000101100000: product(closed-ordinal-c-plus, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness85 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)))) := ⟨fact63, fact64, fact65, fact66, fact67, fact68, fact72, fact73, fact74, fact76, fact78, fact79, fact80, fact81, fact83, fact84, fact85, fact86, fact87, fact75, fact88, fact71, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises85 : Core.studyRow ((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)) = (fun i ↦ (212992 : Nat).testBit i.val) :=
  Core.mk_realises 212992 (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact72) (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_false fact79) (dec_false fact80) (dec_false fact81) (dec_true fact83) (dec_false fact84) (dec_true fact85) (dec_true fact86) (dec_false fact87) (dec_false fact75) (dec_false fact88) (dec_false fact71) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow85 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (212992 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedOrdinalCPlus.Space) × (ℕ × OnePoint ℕ)), inferInstance, fact90, realises85⟩
-- 00000000000010001100000: sum(open-rigid-dendrite, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness87 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact93, fact96, fact97, fact99, fact101, fact109, fact117, fact118, fact122, fact128, fact129, fact130, fact131, fact132, fact135, fact146, fact148, fact150, fact154, fact120, fact145, fact127, fact157⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises87 : Core.studyRow ((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (200704 : Nat).testBit i.val) :=
  Core.mk_realises 200704 (dec_false fact93) (dec_false fact96) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_false fact109) (dec_false fact117) (dec_false fact118) (dec_false fact122) (dec_false fact128) (dec_false fact129) (dec_false fact130) (dec_true fact131) (dec_false fact132) (dec_false fact135) (dec_false fact146) (dec_true fact148) (dec_true fact150) (dec_false fact154) (dec_false fact120) (dec_false fact145) (dec_false fact127) (dec_false fact157)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow87 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (200704 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.OpenRigidDendrite) ⊕ (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact141, realises87⟩
-- 00000000001000000000000: sum(baire-space, countable-sum-sierpinski)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness92 : (¬(TopologyByExample.RigidSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T1Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(T2Space ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(CompactSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(PreconnectedSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(DiscreteTopology ((ℕ → ℕ) ⊕ (ℕ × Prop)))) ∧ (¬(Finite ((ℕ → ℕ) ⊕ (ℕ × Prop)))) := ⟨fact158, fact159, fact160, fact161, fact162, fact163, fact170, fact175, fact179, fact181, fact183, fact187, fact189, fact191, fact193, fact196, fact174, fact198, fact199, fact176, fact201, fact180, fact202⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises92 : Core.studyRow ((ℕ → ℕ) ⊕ (ℕ × Prop)) = (fun i ↦ (1024 : Nat).testBit i.val) :=
  Core.mk_realises 1024 (dec_false fact158) (dec_false fact159) (dec_false fact160) (dec_false fact161) (dec_false fact162) (dec_false fact163) (dec_false fact170) (dec_false fact175) (dec_false fact179) (dec_false fact181) (dec_true fact183) (dec_false fact187) (dec_false fact189) (dec_false fact191) (dec_false fact193) (dec_false fact196) (dec_false fact174) (dec_false fact198) (dec_false fact199) (dec_false fact176) (dec_false fact201) (dec_false fact180) (dec_false fact202)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow92 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1024 : Nat).testBit i.val) :=
  ⟨((ℕ → ℕ) ⊕ (ℕ × Prop)), inferInstance, fact172, realises92⟩
-- 00000000001000001100000: product(appert-space, discrete-naturals-times-opc-discrete-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness94 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (T1Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (T2Space ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(DiscreteTopology ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) ∧ (¬(Finite ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)))) := ⟨fact204, fact205, fact206, fact207, fact208, fact209, fact212, fact213, fact214, fact216, fact217, fact218, fact219, fact220, fact222, fact223, fact224, fact225, fact226, fact215, fact227, fact211, fact228⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises94 : Core.studyRow ((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)) = (fun i ↦ (197632 : Nat).testBit i.val) :=
  Core.mk_realises 197632 (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact216) (dec_true fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact222) (dec_false fact223) (dec_true fact224) (dec_true fact225) (dec_false fact226) (dec_false fact215) (dec_false fact227) (dec_false fact211) (dec_false fact228)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow94 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (197632 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Appert) × (ℕ × OnePoint ℕ)), inferInstance, fact229, realises94⟩
-- 00000000001000101100000: product(discrete-naturals-times-opc-discrete-naturals, fort-two-to-c)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness97 : (¬(TopologyByExample.RigidSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (T1Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (T2Space ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space))) ∧ (¬(CompactSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(PreconnectedSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(DiscreteTopology ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) ∧ (¬(Finite ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)))) := ⟨fact231, fact232, fact233, fact234, fact235, fact236, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact249, fact250, fact251, fact252, fact253, fact242, fact254, fact238, fact255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises97 : Core.studyRow ((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)) = (fun i ↦ (214016 : Nat).testBit i.val) :=
  Core.mk_realises 214016 (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_false fact243) (dec_true fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_true fact249) (dec_false fact250) (dec_true fact251) (dec_true fact252) (dec_false fact253) (dec_false fact242) (dec_false fact254) (dec_false fact238) (dec_false fact255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow97 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (214016 : Nat).testBit i.val) :=
  ⟨((ℕ × OnePoint ℕ) × (TopologyByExample.FortTwoToC.Space)), inferInstance, fact256, realises97⟩
-- 00000011101101101100000: product(baire-metric-c, countable-power-sorgenfrey-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness122 : (¬(TopologyByExample.RigidSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologyByExample.CompactOpenHomeoGroup ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.HomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.BihomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (T1Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (T2Space ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine))) ∧ (¬(CompactSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(PreconnectedSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(DiscreteTopology ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) ∧ (¬(Finite ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)))) := ⟨fact258, fact259, fact260, fact261, fact262, fact263, fact265, fact269, fact272, fact273, fact275, fact277, fact278, fact281, fact283, fact289, fact290, fact291, fact292, fact293, fact288, fact294, fact295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises122 : Core.studyRow ((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)) = (fun i ↦ (224704 : Nat).testBit i.val) :=
  Core.mk_realises 224704 (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_false fact262) (dec_false fact263) (dec_true fact265) (dec_true fact269) (dec_true fact272) (dec_false fact273) (dec_true fact275) (dec_true fact277) (dec_false fact278) (dec_true fact281) (dec_true fact283) (dec_false fact289) (dec_true fact290) (dec_true fact291) (dec_false fact292) (dec_false fact293) (dec_false fact288) (dec_false fact294) (dec_false fact295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow122 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (224704 : Nat).testBit i.val) :=
  ⟨((ℕ → WithDiscreteTopology ℝ) × (ℕ → TopologyByExample.SorgenfreyLine)), inferInstance, fact287, realises122⟩
-- 00000100000010101100100: sum(discrete-ordinal-limit-successors, open-rigid-dendrite)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness135 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (T1Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (T2Space ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(CompactSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (TopologicalSpace.MetrizableSpace ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite))) ∧ (¬(DiscreteTopology ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) ∧ (¬(Finite ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)))) := ⟨fact296, fact297, fact298, fact299, fact300, fact302, fact303, fact304, fact307, fact309, fact310, fact311, fact312, fact313, fact315, fact316, fact317, fact318, fact319, fact305, fact320, fact308, fact321⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises135 : Core.studyRow ((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)) = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  Core.mk_realises 1265696 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact307) (dec_false fact309) (dec_false fact310) (dec_false fact311) (dec_true fact312) (dec_false fact313) (dec_true fact315) (dec_false fact316) (dec_true fact317) (dec_true fact318) (dec_false fact319) (dec_false fact305) (dec_true fact320) (dec_false fact308) (dec_false fact321)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow135 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1265696 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace) ⊕ (TopologyByExample.OpenRigidDendrite)), inferInstance, fact322, realises135⟩
-- 00000100001000100000000: sum(four-point-crown, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness139 : (¬(TopologyByExample.RigidSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.OpenOrbitsSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T1Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(T2Space ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact323, fact324, fact325, fact326, fact327, fact329, fact330, fact333, fact337, fact339, fact340, fact341, fact342, fact343, fact345, fact347, fact332, fact348, fact349, fact335, fact350, fact338, fact351⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises139 : Core.studyRow ((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (17440 : Nat).testBit i.val) :=
  Core.mk_realises 17440 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_true fact329) (dec_false fact330) (dec_false fact333) (dec_false fact337) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact345) (dec_false fact347) (dec_false fact332) (dec_false fact348) (dec_false fact349) (dec_false fact335) (dec_false fact350) (dec_false fact338) (dec_false fact351)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow139 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (17440 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.FourPointCrown) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact331, realises139⟩
-- 00000100001101101000000: sum(cofinite-naturals, discrete-ordinal-limit-successors)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness157 : (¬(TopologyByExample.RigidSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.OpenOrbitsSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.HomeomorphismFixedPointProperty ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (TopologyByExample.StronglyLocallyHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (TopologyByExample.CountableDenseHomogeneousSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (T1Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace))) ∧ (¬(T2Space ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(CompactSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(PreconnectedSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(TopologicalSpace.MetrizableSpace ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(DiscreteTopology ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) ∧ (¬(Finite ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)))) := ⟨fact352, fact353, fact354, fact355, fact356, fact358, fact359, fact360, fact364, fact366, fact367, fact368, fact369, fact370, fact372, fact374, fact375, fact376, fact377, fact362, fact378, fact365, fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises157 : Core.studyRow ((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)) = (fun i ↦ (93216 : Nat).testBit i.val) :=
  Core.mk_realises 93216 (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact358) (dec_false fact359) (dec_false fact360) (dec_false fact364) (dec_false fact366) (dec_true fact367) (dec_true fact368) (dec_false fact369) (dec_true fact370) (dec_true fact372) (dec_false fact374) (dec_true fact375) (dec_false fact376) (dec_false fact377) (dec_false fact362) (dec_false fact378) (dec_false fact365) (dec_false fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow157 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (93216 : Nat).testBit i.val) :=
  ⟨((CofiniteTopology ℕ) ⊕ (TopologyByExample.DiscreteSourceCardinalities.OrdinalSpace)), inferInstance, fact380, realises157⟩
-- 00000100001110001110100: sum(countable-power-pseudo-arc, one-point-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness192 : (¬(TopologyByExample.RigidSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.FiniteHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AbelianHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.TorsionHomeomorphismGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.CompactOpenHomeoGroup ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.HomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.BihomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.StronglyTwoHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.UniquelyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologyByExample.FinitelyManyOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.OpenOrbitsSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (TopologyByExample.HomeomorphismFixedPointProperty ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(TopologyByExample.StronglyLocallyHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.CountableDenseHomogeneousSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(TopologyByExample.AdmitsTopologicalGroupStructure ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (T1Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (T2Space ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (CompactSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(PreconnectedSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (TopologicalSpace.MetrizableSpace ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit))) ∧ (¬(DiscreteTopology ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) ∧ (¬(Finite ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)))) := ⟨fact383, fact386, fact387, fact389, fact391, fact398, fact400, fact401, fact405, fact410, fact413, fact415, fact416, fact423, fact424, fact425, fact427, fact428, fact429, fact402, fact431, fact409, fact435⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises192 : Core.studyRow ((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)) = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  Core.mk_realises 1514528 (dec_false fact383) (dec_false fact386) (dec_false fact387) (dec_false fact389) (dec_false fact391) (dec_true fact398) (dec_false fact400) (dec_false fact401) (dec_false fact405) (dec_false fact410) (dec_true fact413) (dec_true fact415) (dec_true fact416) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_true fact427) (dec_true fact428) (dec_true fact429) (dec_false fact402) (dec_true fact431) (dec_false fact409) (dec_false fact435)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow192 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1514528 : Nat).testBit i.val) :=
  ⟨((ℕ → TopologyByExample.PseudoArcConstruction.Space) ⊕ (Unit)), inferInstance, fact436, realises192⟩
end TopologyByExample.Slices.HomeomorphismGroups.Witnesses
